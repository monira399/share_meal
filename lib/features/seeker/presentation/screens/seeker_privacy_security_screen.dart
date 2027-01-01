
import 'package:flutter/material.dart';
import 'package:share_meal/features/seeker/presentation/screens/seeker_change_password_screen.dart';
import 'package:share_meal/features/seeker/presentation/screens/seeker_update_email_screen.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../donor/presentation/widgets/app_snack_bar.dart';
import '../widget/security/seeker_security_section.dart';
import '../widget/security/seeker_security_tile.dart';

class SeekerPrivacySecurityScreen extends StatelessWidget {
  const SeekerPrivacySecurityScreen({super.key});

  static const String name = '/seeker-privacy-security';

  void _showMessage(BuildContext context, String message) {
    AppSnackBar.show(
      context,
      message: message,
      type: SnackBarType.info,
    );
  }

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
      appBar: const CustomAppBar(title: 'Privacy & Security'),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 750),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              const SeekerSecuritySection(
                title: 'Account Security',
                child: SizedBox.shrink(),
              ),
              SeekerSecurityTile(
                icon: Icons.lock_outline_rounded,
                title: 'Change Password',
                subtitle: 'Update your account password',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    SeekerChangePasswordScreen.name,
                  );
                },
              ),
              SeekerSecurityTile(
                icon: Icons.email_outlined,
                title: 'Update Email',
                subtitle: 'Manage your registered email address',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    SeekerUpdateEmailScreen.name,
                  );
                },
              ),
              const SeekerSecuritySection(
                title: 'Privacy',
                child: SizedBox.shrink(),
              ),
              SeekerSecurityTile(
                icon: Icons.privacy_tip_outlined,
                title: 'Personal Information',
                subtitle: 'Manage your personal information',
                onTap: () => _showMessage(
                  context,
                  'Privacy settings will be available soon.',
                ),
              ),
              const SeekerSecuritySection(
                title: 'Danger Zone',
                child: SizedBox.shrink(),
              ),
              SeekerSecurityTile(
                icon: Icons.delete_outline_rounded,
                title: 'Delete Account',
                subtitle: 'Permanently delete your ShareMeal account',
                isDestructive: true,
                onTap: () => _showMessage(
                  context,
                  'Account deletion will be connected with Firebase.',
                ),
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  'Your privacy matters to ShareMeal.',
                  style: TextStyle(
                    color: AppColors.secondaryTextColor,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
