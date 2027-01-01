
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../widget/legal/seeker_terms_section.dart';

class SeekerTermsScreen extends StatelessWidget {
  const SeekerTermsScreen({super.key});

  static const String name = '/seeker-terms';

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
      appBar: const CustomAppBar(title: 'Terms & Conditions'),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: const [
              Text(
                'Terms of Service',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Please read these terms carefully before using ShareMeal.',
                style: TextStyle(
                  color: AppColors.secondaryTextColor,
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 20),
              SeekerTermsSection(
                number: '01',
                title: 'Acceptance of Terms',
                description:
                'By accessing or using ShareMeal, you agree to follow '
                    'these terms and applicable laws. If you do not agree, '
                    'please do not use the platform.',
              ),
              SeekerTermsSection(
                number: '02',
                title: 'User Responsibilities',
                description:
                'Users must provide accurate information, protect '
                    'their account credentials, and use the platform '
                    'respectfully and responsibly.',
              ),
              SeekerTermsSection(
                number: '03',
                title: 'Food Sharing Guidelines',
                description:
                'Donors should provide honest food descriptions, '
                    'accurate availability, and relevant food safety '
                    'information. Seekers should review food details '
                    'before requesting.',
              ),
              SeekerTermsSection(
                number: '04',
                title: 'Requests & Reservations',
                description:
                'Food requests depend on availability and donor '
                    'approval. Users should communicate responsibly and '
                    'follow agreed pickup arrangements.',
              ),
              SeekerTermsSection(
                number: '05',
                title: 'Food Safety & Liability',
                description:
                'Users should handle, store, transport, and consume '
                    'food responsibly. ShareMeal is a platform connecting '
                    'users and does not replace proper food safety '
                    'practices or applicable regulations.',
              ),
              SeekerTermsSection(
                number: '06',
                title: 'Account Termination',
                description:
                'ShareMeal may restrict or suspend accounts that '
                    'violate these terms, misuse the platform, or create '
                    'risks for other users.',
              ),
              SeekerTermsSection(
                number: '07',
                title: 'Changes to These Terms',
                description:
                'These terms may be updated as ShareMeal evolves. '
                    'Updated terms will be published through the platform.',
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  'Thank you for being part of ShareMeal.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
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
