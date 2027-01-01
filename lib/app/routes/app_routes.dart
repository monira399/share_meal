import 'package:flutter/material.dart';

import 'package:share_meal/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:share_meal/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:share_meal/features/seeker/models/seeker_food_item.dart';
import 'package:share_meal/features/seeker/models/seeker_profile_data.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/donor/notifications/presentation/screens/donor_notifications_screen.dart';
import '../../features/donor/presentation/screens/donor_post_food_screen.dart';
import '../../features/donor/presentation/screens/donor_food_details_screen.dart';
import '../../features/donor/presentation/screens/donor_posts_screen.dart';
import '../../features/donor/presentation/screens/donor_reservation_requests_screen.dart';
import '../../features/donor/presentation/widgets/donor_bottom_nav_bar.dart';
import '../../features/donor/settings/screens/donor_change_password_screen.dart';
import '../../features/donor/settings/screens/donor_settings_screen.dart';
import '../../features/seeker/models/seeker_request_details.dart';
import '../../features/seeker/presentation/screens/seeker_about_screen.dart';
import '../../features/seeker/presentation/screens/seeker_change_password_screen.dart';
import '../../features/seeker/presentation/screens/seeker_edit_profile_screen.dart';
import '../../features/seeker/presentation/screens/seeker_food_details_screen.dart';
import '../../features/seeker/presentation/screens/seeker_food_request_screen.dart';
import '../../features/seeker/presentation/screens/seeker_help_support_screen.dart';
import '../../features/seeker/presentation/screens/seeker_notifications_screen.dart';
import '../../features/seeker/presentation/screens/seeker_privacy_policy_screen.dart';
import '../../features/seeker/presentation/screens/seeker_privacy_security_screen.dart';
import '../../features/seeker/presentation/screens/seeker_request_details_screen.dart';
import '../../features/seeker/presentation/screens/seeker_requests_screen.dart';
import '../../features/seeker/presentation/screens/seeker_terms_screen.dart';
import '../../features/seeker/presentation/screens/seeker_update_email_screen.dart';
import '../../features/seeker/presentation/screens/seeker_address_screen.dart';
import '../../features/seeker/presentation/widget/seeker_bottom_nav_bar.dart';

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

      // Seeker
      case SeekerBottomNavBar.name:
        widget = const SeekerBottomNavBar();
        break;

      case SeekerFoodDetailsScreen.name:
        final food = settings.arguments;
        if (food is SeekerFoodItem) {
          widget = SeekerFoodDetailsScreen(food: food);
        } else {
          widget = const Scaffold(
            body: Center(child: Text('Food Information not found')),
          );
        }
        break;

      case SeekerFoodRequestScreen.name:
        final food = settings.arguments;
        if (food is SeekerFoodItem) {
          widget = SeekerFoodRequestScreen(food: food);
        } else {
          widget = const Scaffold(
            body: Center(child: Text('Food Information not found')),
          );
        }
        break;

      case SeekerRequestsScreen.name:
        widget = const SeekerRequestsScreen();
        break;

      case SeekerRequestDetailsScreen.name:
        final request = settings.arguments;

        if (request is SeekerRequestDetails) {
          widget = SeekerRequestDetailsScreen(request: request);
        } else {
          widget = const Scaffold(
            body: Center(child: Text('Request Information not found')),
          );
        }
        break;

      case SeekerEditProfileScreen.name:
        final profile = settings.arguments;

        if (profile is SeekerProfileData) {
          widget = SeekerEditProfileScreen(profile: profile);
        } else {
          widget = const Scaffold(
            body: Center(child: Text('Profile Information not found')),
          );
        }
        break;

      case SeekerNotificationsScreen.name:
        widget = const SeekerNotificationsScreen();
        break;

      case SeekerHelpSupportScreen.name:
        widget = const SeekerHelpSupportScreen();
        break;

      case SeekerAddressScreen.name:
        widget = const SeekerAddressScreen();
        break;

      case SeekerPrivacySecurityScreen.name:
        widget = const SeekerPrivacySecurityScreen();
        break;

      case SeekerAboutScreen.name:
        widget = const SeekerAboutScreen();
        break;

      case SeekerTermsScreen.name:
        widget = const SeekerTermsScreen();
        break;

      case SeekerPrivacyPolicyScreen.name:
        widget = const SeekerPrivacyPolicyScreen();
        break;

      case SeekerChangePasswordScreen.name:
        widget = const SeekerChangePasswordScreen();
        break;

      case SeekerUpdateEmailScreen.name:
        widget = const SeekerUpdateEmailScreen();
        break;

      case DonorNotificationsScreen.name:
        widget = const DonorNotificationsScreen();
        break;

        case DonorSettingsScreen.name:
        widget = const DonorSettingsScreen();
        break;

        case DonorChangePasswordScreen.name:
        widget = const DonorChangePasswordScreen();
        break;

      default:
        widget = const Scaffold(body: Center(child: Text('Page Not Found')));
        break;
    }

    return MaterialPageRoute<dynamic>(
      builder: (context) => widget,
      settings: settings,
    );
  }
}
