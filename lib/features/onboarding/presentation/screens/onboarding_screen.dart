import 'package:flutter/material.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';
import 'package:share_meal/features/onboarding/presentation/widgets/onboarding_indicator.dart';

import '../../../auth/presentation/screens/login_screen.dart';
import '../widgets/onboarding_page_view.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const String name = '/onboarding';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final imageHeight = ResponsiveHelper.responsiveValue(
      context,
      mobile: 200,
      tablet: 250,
      desktop: 300,
    );
    final imageWidth = ResponsiveHelper.responsiveValue(
      context,
      mobile: 250,
      tablet: 300,
      desktop: 350,
    );
    final pagePadding = ResponsiveHelper.responsivePadding(
      context,
      mobile: 16,
      tablet: 24,
      desktop: 32,
    );
    final sectionSpacing = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 12,
      tablet: 18,
      desktop: 24,
    );
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: pagePadding,
              child: Column(
                children: [
                  OnboardingPageView(
                    pageController: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });
                    },
                    imageHeight: imageHeight,
                    imageWidth: imageWidth,
                    sectionSpacing: sectionSpacing,
                  ),

                  SizedBox(height: sectionSpacing),

                  OnboardingIndicator(currentPage: _currentPage, pageCount: 3),

                  SizedBox(height: sectionSpacing),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: _goToLogin,
                        child: const Text('Skip'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (_currentPage < 2) {
                            _pageController.nextPage(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          } else {
                            _goToLogin();
                          }
                        },
                        child: Text(_currentPage == 2 ? 'Get Started' : 'Next'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _goToLogin() {
    Navigator.pushReplacementNamed(context, LoginScreen.name);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
