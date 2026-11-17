import 'package:flutter/material.dart';
import 'package:share_meal/features/onboarding/presentation/screens/onboarding_screen.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';

class AppRoutes {
  static Route<dynamic> routes(RouteSettings settings) {
    late Widget widget;

    switch (settings.name) {
      case SplashScreen.name:
        widget = const SplashScreen();
        break;
      case OnboardingScreen.name:
        widget = OnboardingScreen();
        break;
      case LoginScreen.name:
        widget = LoginScreen();
        break;
      case SignUpScreen.name:
        widget = SignUpScreen();
        break;
      default:
        widget = const Scaffold(body: Center(child: Text('Page Not Found')));
        break;
    }
    return MaterialPageRoute(builder: (context) => widget);
  }
}
