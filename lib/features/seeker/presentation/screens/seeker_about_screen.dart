
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../widget/about/seeker_about_header.dart';
import '../widget/about/seeker_about_info_card.dart';

class SeekerAboutScreen extends StatelessWidget {
  const SeekerAboutScreen({super.key});

  static const String name = '/seeker-about';

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 16.0,
      tablet: 28.0,
      desktop: 36.0,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(title: 'About ShareMeal'),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 750),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: const [
              SeekerAboutHeader(),
              SizedBox(height: 24),
              SeekerAboutInfoCard(
                icon: Icons.flag_outlined,
                title: 'Our Mission',
                description:
                'Our mission is to reduce food waste and connect '
                    'surplus food with people who need it.',
              ),
              SeekerAboutInfoCard(
                icon: Icons.volunteer_activism_outlined,
                title: 'How ShareMeal Works',
                description:
                'Donors share available food, and seekers can '
                    'discover and request food through one platform.',
              ),
              SeekerAboutInfoCard(
                icon: Icons.eco_outlined,
                title: 'Our Impact',
                description:
                'Every shared meal can help reduce food waste, '
                    'support communities, and spread kindness.',
              ),
              SizedBox(height: 18),
              Center(
                child: Text(
                  'Version 1.0.0',
                  style: TextStyle(
                    color: AppColors.secondaryTextColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 6),
              Center(
                child: Text(
                  'Made with care for a better community.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.secondaryTextColor,
                    fontSize: 12,
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
