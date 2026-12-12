
import 'package:flutter/material.dart';

import 'package:share_meal/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:share_meal/features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/donor/presentation/screens/donor_post_food_screen.dart';
import '../../features/donor/presentation/screens/donor_food_details_screen.dart';
import '../../features/donor/presentation/screens/donor_posts_screen.dart';
import '../../features/donor/presentation/screens/donor_reservation_requests_screen.dart';
import '../../features/donor/presentation/widgets/donor_bottom_nav_bar.dart';
import '../../features/notifications/donor/notification/presentation/screens/notification_screen.dart';

class AppRoutes {
  static Route<dynamic> routes(RouteSettings settings) {
    late Widget widget;

    switch (settings.name) {
    // Authentication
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

      case ForgotPasswordScreen.name:
        widget = ForgotPasswordScreen();
        break;

    // Donor
      case DonorBottomNavBar.name:
        widget = const DonorBottomNavBar();
        break;

      case DonorPostFoodScreen.name:
        widget = const DonorPostFoodScreen();
        break;

        case DonorPostsScreen.name:
        widget = const DonorPostsScreen();
        break;

      case DonorFoodDetailsScreen.name:
        widget = const DonorFoodDetailsScreen();
        break;

      case DonorReservationRequestsScreen.name:
        widget = const DonorReservationRequestsScreen();
        break;

      case NotificationScreen.name:
        widget = const NotificationScreen();
        break;

      default:
        widget = const Scaffold(
          body: Center(
            child: Text('Page Not Found'),
          ),
        );
        break;
    }

    return MaterialPageRoute(
      builder: (context) => widget,
      settings: settings,
    );
  }
}
