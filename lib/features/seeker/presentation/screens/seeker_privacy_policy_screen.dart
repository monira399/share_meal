
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../widget/legal/seeker_policy_section.dart';

class SeekerPrivacyPolicyScreen extends StatelessWidget {
  const SeekerPrivacyPolicyScreen({super.key});

  static const String name = '/seeker-privacy-policy';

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
      appBar: const CustomAppBar(title: 'Privacy Policy'),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: const [
              Text(
                'Your Privacy Matters',
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'This policy explains how ShareMeal may collect, use, '
                    'and protect your information when you use our platform.',
                style: TextStyle(
                  color: AppColors.secondaryTextColor,
                  fontSize: 13,
                  height: 1.6,
                ),
              ),
              SizedBox(height: 20),
              SeekerPolicySection(
                icon: Icons.person_outline_rounded,
                title: 'Information We Collect',
                description:
                'We may collect information such as your name, '
                    'email address, phone number, profile details, '
                    'and saved delivery or pickup addresses.',
              ),
              SeekerPolicySection(
                icon: Icons.settings_outlined,
                title: 'How We Use Information',
                description:
                'Your information may be used to manage your account, '
                    'connect donors and seekers, process food requests, '
                    'and improve the ShareMeal experience.',
              ),
              SeekerPolicySection(
                icon: Icons.people_outline_rounded,
                title: 'Information Sharing',
                description:
                'Relevant information may be shared between donors '
                    'and seekers when necessary to coordinate food '
                    'requests and pickup arrangements.',
              ),
              SeekerPolicySection(
                icon: Icons.security_outlined,
                title: 'Data Security',
                description:
                'We aim to use appropriate safeguards to protect '
                    'user information. However, no online platform can '
                    'guarantee absolute security.',
              ),
              SeekerPolicySection(
                icon: Icons.manage_accounts_outlined,
                title: 'Your Privacy Rights',
                description:
                'You may request access to, correction of, or '
                    'deletion of your personal information, subject '
                    'to applicable laws and platform requirements.',
              ),
              SeekerPolicySection(
                icon: Icons.update_rounded,
                title: 'Policy Updates',
                description:
                'We may update this policy as our services and '
                    'privacy practices change. Updated information '
                    'will be published through ShareMeal.',
              ),
              SeekerPolicySection(
                icon: Icons.support_agent_rounded,
                title: 'Contact Us',
                description:
                'If you have questions about this privacy policy, '
                    'please contact the ShareMeal support team.',
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  'Thank you for trusting ShareMeal.',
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
