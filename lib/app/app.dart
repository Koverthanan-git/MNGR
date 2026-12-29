import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'lock_screen.dart';
import 'navigation.dart';
import 'providers.dart';

class _NoPageTransitionsBuilder extends PageTransitionsBuilder {
  const _NoPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return child;
  }
}

class HomeBookApp extends ConsumerStatefulWidget {
  const HomeBookApp({super.key});

  @override
  ConsumerState<HomeBookApp> createState() => _HomeBookAppState();
}

class _HomeBookAppState extends ConsumerState<HomeBookApp> with WidgetsBindingObserver {
  Timer? _idleTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    _idleTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden) {
      _lockIfBackgroundEnabled();
    }
  }

  Future<void> _lockIfBackgroundEnabled() async {
    final lock = ref.read(appLockServiceProvider);
    final pinEnabled = await lock.isPinEnabled();
    if (!pinEnabled) return;
    final bgLock = await lock.isLockOnBackgroundEnabled();
    if (!mounted) return;
    if (bgLock && ref.read(appUnlockedProvider)) {
      ref.read(appUnlockedProvider.notifier).lock();
    }
  }

  void _resetIdleTimer() {
    _idleTimer?.cancel();
    final snap = ref.read(homeBookControllerProvider).value;
    if (snap == null || !snap.pinEnabled || snap.autoLockMinutes <= 0) return;
    if (!ref.read(appUnlockedProvider)) return;
    _idleTimer = Timer(Duration(minutes: snap.autoLockMinutes), () {
      if (mounted && ref.read(appUnlockedProvider)) {
        ref.read(appUnlockedProvider.notifier).lock();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final unlocked = ref.watch(appUnlockedProvider);
    final localeCode = ref.watch(homeBookControllerProvider).value?.localeCode ?? 'en';

    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _resetIdleTimer(),
      child: MaterialApp(
        locale: Locale(localeCode),
        onGenerateTitle: (ctx) => AppLocalizations.of(ctx).appTitle,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          visualDensity: VisualDensity.compact,
          colorSchemeSeed: Colors.teal,
          splashFactory: NoSplash.splashFactory,
          pageTransitionsTheme: const PageTransitionsTheme(
            builders: {
              TargetPlatform.android: _NoPageTransitionsBuilder(),
              TargetPlatform.windows: _NoPageTransitionsBuilder(),
              TargetPlatform.linux: _NoPageTransitionsBuilder(),
              TargetPlatform.macOS: _NoPageTransitionsBuilder(),
              TargetPlatform.iOS: _NoPageTransitionsBuilder(),
            },
          ),
          cardTheme: const CardThemeData(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(6)),
              side: BorderSide(color: Color(0xFFD0D7DE)),
            ),
          ),
        ),
        home: unlocked ? const HomeShell() : const LockScreen(),
      ),
    );
  }
}
