import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/security/app_lock_service.dart';
import '../l10n/app_localizations.dart';
import 'providers.dart';

class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  final _pinController = TextEditingController();
  String? _error;
  bool _busy = false;
  bool _biometricAvailable = false;
  int _lockoutSeconds = 0;
  Timer? _cooldownTimer;

  @override
  void initState() {
    super.initState();
    _initLockState();
  }

  Future<void> _initLockState() async {
    final lock = ref.read(appLockServiceProvider);
    final bio = await lock.isBiometricEnabled();
    final rem = await lock.getLockoutRemainingSeconds();
    if (!mounted) return;
    setState(() {
      _biometricAvailable = bio;
      _lockoutSeconds = rem;
    });
    if (rem > 0) {
      _startCooldownTimer();
    } else if (bio) {
      await _unlockWithBiometrics();
    }
  }

  void _startCooldownTimer() {
    _cooldownTimer?.cancel();
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (t) async {
      final rem = await ref.read(appLockServiceProvider).getLockoutRemainingSeconds();
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() => _lockoutSeconds = rem);
      if (rem <= 0) {
        t.cancel();
      }
    });
  }

  Future<void> _unlockWithPin() async {
    if (_lockoutSeconds > 0) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final lock = ref.read(appLockServiceProvider);
    final ok = await lock.verifyPin(_pinController.text);
    if (!mounted) return;
    if (ok) {
      ref.read(appUnlockedProvider.notifier).unlock();
    } else {
      final rem = await lock.getLockoutRemainingSeconds();
      final attempts = await lock.getFailedAttempts();
      if (!mounted) return;
      _pinController.clear();
      setState(() {
        _busy = false;
        _lockoutSeconds = rem;
        _error = rem > 0
            ? 'Too many attempts. Try again in ${rem}s.'
            : '${AppLocalizations.of(context).wrongPin} ($attempts/${AppLockService.maxAttemptsBeforeLockout})';
      });
      if (rem > 0) _startCooldownTimer();
    }
  }

  Future<void> _unlockWithBiometrics() async {
    final l10n = AppLocalizations.of(context);
    final ok = await ref.read(appLockServiceProvider).tryBiometricUnlock(l10n.unlockTitle);
    if (!mounted) return;
    if (ok) {
      ref.read(appUnlockedProvider.notifier).unlock();
    }
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lockedOut = _lockoutSeconds > 0;
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.unlockTitle, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _pinController,
                    obscureText: true,
                    enabled: !lockedOut,
                    keyboardType: TextInputType.number,
                    autofocus: !lockedOut,
                    onSubmitted: (_) => _unlockWithPin(),
                    decoration: InputDecoration(
                      labelText: l10n.enterPin,
                      errorText: lockedOut
                          ? 'Locked for ${_lockoutSeconds}s after repeated failed attempts.'
                          : _error,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: (_busy || lockedOut) ? null : _unlockWithPin,
                    child: Text(l10n.unlockTitle),
                  ),
                  if (_biometricAvailable) ...[
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: _busy ? null : _unlockWithBiometrics,
                      icon: const Icon(Icons.fingerprint),
                      label: Text(l10n.useBiometrics),
                    ),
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
