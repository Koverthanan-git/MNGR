import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import 'app/app.dart';
import 'app/providers.dart';
import 'core/database/app_database.dart';
import 'core/security/app_lock_service.dart';
import 'core/security/flutter_secure_adapters.dart';
import 'core/sync/hlc.dart';
import 'core/sync/sync_engine.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const _HomeBookBootstrap());
}

class _HomeBookBootstrap extends StatefulWidget {
  const _HomeBookBootstrap();

  @override
  State<_HomeBookBootstrap> createState() => _HomeBookBootstrapState();
}

class _HomeBookBootstrapState extends State<_HomeBookBootstrap> {
  AppDatabase? _db;
  AppLockService? _lockService;
  HlcClock? _clock;
  bool _pinEnabled = false;
  String? _error;
  File? _dbFile;
  bool _canOfferReset = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    setState(() {
      _error = null;
      _canOfferReset = false;
    });
    AppDatabase? candidateDb;
    try {
      // Read/create the master 256-bit DB key from OS Keychain ONCE at startup.
      final keyStore = FlutterSecureKeyStore();
      final bootstrapLock = AppLockService(secretStore: keyStore);
      final dbKeyHex = await bootstrapLock.getOrCreateDatabaseKeyHex();

      final dir = await getApplicationSupportDirectory();
      final dbFile = File(p.join(dir.path, 'home_book.db'));
      _dbFile = dbFile;
      final db = AppDatabase.openEncrypted(file: dbFile, encryptionKeyHex: dbKeyHex);
      candidateDb = db;

      // Keep PIN hash, lockout state, and auto-lock settings inside the
      // already-encrypted SQLite database so UI clicks never hit the Keychain.
      final lockService = AppLockService(
        secretStore: EncryptedDbSecretKeyStore(db),
        biometricVerifier: LocalAuthBiometricVerifier(),
      );
      final pinEnabled = await lockService.isPinEnabled();

      // Persist a stable local device ID inside the encrypted DB.
      final existingDev = await (db.select(db.appSettings)
            ..where((t) => t.key.equals('local_device_id')))
          .getSingleOrNull();
      final deviceId = existingDev?.value ?? const Uuid().v4();
      if (existingDev == null) {
        await db.into(db.appSettings).insertOnConflictUpdate(
              AppSettingsCompanion.insert(key: 'local_device_id', value: deviceId),
            );
      }
      final clock = HlcClock(deviceId: deviceId);
      final syncEngine = SyncEngine(db: db, clock: clock);
      final members = await db.select(db.familyMembers).get();
      final primaryMemberId = members.isNotEmpty ? members.first.id : 'member_owner';
      await syncEngine.ensureIdentity(
        defaultDeviceName: Platform.localHostname,
        memberId: primaryMemberId,
      );
      await syncEngine.bootstrapExistingLocalRows(fallbackMemberId: primaryMemberId);

      if (!mounted) {
        await db.close();
        return;
      }
      setState(() {
        _lockService = lockService;
        _db = db;
        _clock = clock;
        _pinEnabled = pinEnabled;
      });
    } on PlatformException catch (e) {
      await candidateDb?.close();
      if (!mounted) return;
      final isCanceled = e.code == 'Unexpected security result code' &&
          (e.message?.contains('canceled') ?? false);
      setState(() {
        _error = isCanceled
            ? 'Keychain access was canceled.\n\nOn macOS, click "Allow" or "Always Allow" with your Mac login password so Home Book can read its database encryption key.'
            : 'Secure storage error: ${e.message ?? e.code}';
      });
    } on Object catch (e) {
      await candidateDb?.close();
      if (!mounted) return;
      final msg = e.toString().toLowerCase();
      final likelyKeyMismatch = msg.contains('not a database') ||
          msg.contains('encrypted') ||
          msg.contains('file is not a database') ||
          msg.contains('code 26');
      setState(() {
        _canOfferReset = likelyKeyMismatch && (_dbFile?.existsSync() ?? false);
        _error = likelyKeyMismatch
            ? 'Could not decrypt the existing database — the Keychain encryption key was deleted or changed.\n\nYou can restore from an encrypted .hbbackup, or reset to start a fresh encrypted database.'
            : 'Failed to open encrypted database: $e';
      });
    }
  }

  Future<void> _confirmResetDb(BuildContext dialogContext) async {
    final file = _dbFile;
    if (file == null) return;
    final confirmed = await showDialog<bool>(
      context: dialogContext,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset Local Database?'),
        content: const Text(
          'This moves the unreadable home_book.db file aside (home_book.db.old) and creates a brand new encrypted database. Your old data can still be restored later if you have an encrypted .hbbackup file.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Reset & Start Fresh')),
        ],
      ),
    );
    if (confirmed != true) return;
    if (file.existsSync()) {
      final backupPath = '${file.path}.${DateTime.now().millisecondsSinceEpoch}.old';
      await file.rename(backupPath);
    }
    await _init();
  }

  @override
  Widget build(BuildContext context) {
    final db = _db;
    final lock = _lockService;
    if (db != null && lock != null && _clock != null) {
      return ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          appLockServiceProvider.overrideWithValue(lock),
          hlcClockProvider.overrideWithValue(_clock!),
          appUnlockedProvider.overrideWith(() => _InitialUnlockedNotifier(!_pinEnabled)),
        ],
        child: const HomeBookApp(),
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_error == null) ...[
                    const CircularProgressIndicator(),
                    const SizedBox(height: 12),
                    const Text('Opening encrypted database...'),
                  ] else ...[
                    const Icon(Icons.lock_outline, size: 40),
                    const SizedBox(height: 12),
                    Text(_error!, textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _init,
                      child: const Text('Retry'),
                    ),
                    if (_canOfferReset) ...[
                      const SizedBox(height: 8),
                      Builder(
                        builder: (dialogCtx) => OutlinedButton(
                          onPressed: () => _confirmResetDb(dialogCtx),
                          child: const Text('Move Old DB Aside & Start Fresh'),
                        ),
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InitialUnlockedNotifier extends AppUnlockedNotifier {
  _InitialUnlockedNotifier(this._initiallyUnlocked);
  final bool _initiallyUnlocked;

  @override
  bool build() => _initiallyUnlocked;
}
