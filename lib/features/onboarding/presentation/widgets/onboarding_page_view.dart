import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_text_styles.dart';
import 'package:share_meal/core/constants/assets_path.dart';

class OnboardingPageView extends StatelessWidget {
  final PageController pageController;
  final ValueChanged<int> onPageChanged;
  final double imageHeight;
  final double imageWidth;
  final double sectionSpacing;

  const OnboardingPageView({
    super.key,
    required this.pageController,
    required this.onPageChanged,
    required this.imageHeight,
    required this.imageWidth,
    required this.sectionSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 5,
      child: PageView(
        controller: pageController,
        onPageChanged: onPageChanged,
        children: [
          _buildPage(
            image: AssetsPath.splashOnboarding1,
            title: 'Share Food, Share Happiness',
            description: 'Share extra food, reduce waste, and spread kindness.',
          ),
          _buildPage(
            image: AssetsPath.splashOnboarding2,
            title: 'Find Food Near You',
            description:
                'Discover available food nearby and request a reservation with ease.',
          ),
          _buildPage(
            image: AssetsPath.splashOnboarding3,
            title: 'Give Food a Second Chance',
            description:
                'Donate your surplus food and help someone enjoy a fresh meal.',
          ),
        ],
      ),
    );
  }

  Widget _buildPage({
    required String image,
    required String title,
    required String description,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          image,
          height: imageHeight,
          width: imageWidth,
          fit: BoxFit.contain,
        ),
        SizedBox(height: sectionSpacing),
        Text(
          title,
          style: AppTextStyles.headingMedium,
          textAlign: TextAlign.center,
        ),
        Text(
          description,
          style: AppTextStyles.bodyMedium,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
