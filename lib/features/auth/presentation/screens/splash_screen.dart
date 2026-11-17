import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/core/constants/assets_path.dart';
import 'package:share_meal/features/onboarding/presentation/screens/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String name = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _goToOnboardingScreen();
  }

  Future<void> _goToOnboardingScreen() async {
    await Future.delayed(Duration(seconds: 2));

    if (!mounted) return;

    Navigator.pushReplacementNamed(context, OnboardingScreen.name);
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final logoSize = (screenSize.width * 0.30).clamp(90.0, 140.0);
    final spacing = (screenSize.height * 0.03).clamp(16.0, 30.0);
    final loaderSize = (screenSize.width * 0.09).clamp(28.0, 38.0);

    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AssetsPath.logo,
                height: logoSize,
                width: logoSize,
                fit: BoxFit.contain,
              ),
              SizedBox(height: spacing),
              SizedBox(
                height: loaderSize,
                width: loaderSize,
                child: CircularProgressIndicator(
                  color: AppColors.primaryColor,
                  strokeWidth: 3,
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
