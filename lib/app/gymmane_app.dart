import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/keyboard_guard.dart';
import 'app_shell.dart';
import 'desktop.dart';

class GymManeApp extends StatefulWidget {
  const GymManeApp({super.key});

  static double get maxTextScale => fit.textSize == 'large' ? 1.27 : 1.15;

  @override
  State<GymManeApp> createState() => _GymManeAppState();
}

class _GymManeAppState extends State<GymManeApp> with WidgetsBindingObserver {
  var _look = (fit.themeMode, fit.locale, fit.themePref == 'amoled', fit.textSize, fit.calmMotion);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    fit.addListener(_watch);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) fit.syncPeriodProductReminder();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    fit.removeListener(_watch);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      fit.syncPeriodProductReminder();
    }
  }

  void _watch() {
    final look = (fit.themeMode, fit.locale, fit.themePref == 'amoled', fit.textSize, fit.calmMotion);
    if (look != _look) setState(() => _look = look);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'GymMane',
        debugShowCheckedModeBanner: false,
        scrollBehavior: kIsWeb ? const _WebScroll() : null,
        theme: AppTheme.light,
        darkTheme: _look.$3 ? AppTheme.amoled : AppTheme.dark,
        themeMode: _look.$1,
        locale: _look.$2,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        builder: (context, child) {
          final media = MediaQuery.of(context);
          final system = media.textScaler.clamp(maxScaleFactor: GymManeApp.maxTextScale).scale(100) / 100;
          return MediaQuery(
            data: media.copyWith(
              textScaler: TextScaler.linear(system * fit.textFactor),
              disableAnimations: media.disableAnimations || fit.calmMotion,
            ),
            child: kIsWeb ? _WebFrame(child: child!) : KeyboardGuard(child: _ButtonNavScrim(child: child!)),
          );
        },
        home: const AppShell(),
    );
  }
}

class _ButtonNavScrim extends StatelessWidget {
  const _ButtonNavScrim({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bar = MediaQuery.viewPaddingOf(context).bottom;
    final buttons = defaultTargetPlatform == TargetPlatform.android &&
        MediaQuery.systemGestureInsetsOf(context).left == 0;
    return Stack(
      children: [
        child,
        if (buttons && bar > 0)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: bar,
            child: IgnorePointer(child: ColoredBox(color: context.gc.bg)),
          ),
      ],
    );
  }
}

class _WebScroll extends MaterialScrollBehavior {
  const _WebScroll();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };
}

class _WebFrame extends StatelessWidget {
  const _WebFrame({required this.child});

  final Widget child;

  static const _column = 640.0;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final size = media.size;
    if (size.width <= _column + 40 || DesktopScope.wideFor(size.width)) return child;
    return ColoredBox(
      color: context.gc.bg,
      child: Center(
        child: SizedBox(
          width: _column,
          child: MediaQuery(
            data: media.copyWith(size: Size(_column, size.height)),
            child: child,
          ),
        ),
      ),
    );
  }
}
