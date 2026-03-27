import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widget_toolbox/core/theme/app_theme.dart';
import 'package:widget_toolbox/features/customization/widget_preview_screen.dart';
import 'package:widget_toolbox/features/home/home_screen.dart';
import 'package:widget_toolbox/features/onboarding/onboarding_screen.dart';
import 'package:widget_toolbox/features/paywall/paywall_screen.dart';
import 'package:widget_toolbox/features/settings/settings_screen.dart';
import 'package:widget_toolbox/shared/models/widget_info.dart';
import 'package:widget_toolbox/shared/services/home_widget_service.dart';
import 'package:widget_toolbox/widgets/clock/clock_customize_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HomeWidgetService.instance.init();
  runApp(const ProviderScope(child: WidgetToolboxApp()));
}

class WidgetToolboxApp extends StatelessWidget {
  const WidgetToolboxApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Widget Toolbox',
    theme: AppTheme.dark,
    debugShowCheckedModeBanner: false,
    initialRoute: '/onboarding',
    onGenerateRoute: _onGenerateRoute,
  );

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/onboarding':
        return _fade(const OnboardingScreen());
      case '/home':
        return _fade(const HomeScreen());
      case '/paywall':
        return _slide(const PaywallScreen());
      case '/settings':
        return _slide(const SettingsScreen());
      case '/widget/preview':
        final info = settings.arguments as WidgetInfo;
        return _slide(WidgetPreviewScreen(info: info));
      case ClockCustomizeScreen.routeName:
        return _slide(const ClockCustomizeScreen());
      default:
        return null;
    }
  }
}

PageRoute<T> _fade<T>(Widget page) => PageRouteBuilder<T>(
  pageBuilder: (ctx, a, b) => page,
  transitionsBuilder: (ctx, anim, a, child) =>
      FadeTransition(opacity: anim, child: child),
  transitionDuration: const Duration(milliseconds: 250),
);

PageRoute<T> _slide<T>(Widget page) => PageRouteBuilder<T>(
  pageBuilder: (ctx, a, b) => page,
  transitionsBuilder: (ctx, anim, a, child) => SlideTransition(
    position: Tween(
      begin: const Offset(1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
    child: child,
  ),
  transitionDuration: const Duration(milliseconds: 300),
);
