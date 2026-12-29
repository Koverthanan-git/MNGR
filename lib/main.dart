import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'app/app.dart';
import 'app/providers.dart';
import 'core/database/app_database.dart';
import 'core/security/app_lock_service.dart';
import 'core/security/flutter_secure_adapters.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final lockService = AppLockService(
    secretStore: FlutterSecureKeyStore(),
    biometricVerifier: LocalAuthBiometricVerifier(),
  );
  final dbKeyHex = await lockService.getOrCreateDatabaseKeyHex();
  final pinEnabled = await lockService.isPinEnabled();

  final dir = await getApplicationSupportDirectory();
  final dbFile = File(p.join(dir.path, 'home_book.db'));
  final db = AppDatabase.openEncrypted(file: dbFile, encryptionKeyHex: dbKeyHex);

  runApp(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        appLockServiceProvider.overrideWithValue(lockService),
        appUnlockedProvider.overrideWith(() => _InitialUnlockedNotifier(!pinEnabled)),
      ],
      child: const HomeBookApp(),
    ),
  );
}

class _InitialUnlockedNotifier extends AppUnlockedNotifier {
  _InitialUnlockedNotifier(this._initiallyUnlocked);
  final bool _initiallyUnlocked;

  @override
  bool build() => _initiallyUnlocked;
}
