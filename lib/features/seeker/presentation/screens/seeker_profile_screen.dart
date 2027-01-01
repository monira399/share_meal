
import 'package:flutter/material.dart';
import 'package:share_meal/features/seeker/presentation/screens/seeker_about_screen.dart';

import 'package:share_meal/features/seeker/presentation/screens/seeker_help_support_screen.dart';
import 'package:share_meal/features/seeker/presentation/screens/seeker_notifications_screen.dart';
import 'package:share_meal/features/seeker/presentation/screens/seeker_privacy_policy_screen.dart';
import 'package:share_meal/features/seeker/presentation/screens/seeker_privacy_security_screen.dart';
import 'package:share_meal/features/seeker/presentation/screens/seeker_terms_screen.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../donor/presentation/widgets/app_snack_bar.dart';

import '../../models/seeker_profile_data.dart';
import 'seeker_address_screen.dart';
import '../widget/profile/seeker_logout_dialog.dart';
import '../widget/profile/seeker_profile_header.dart';
import '../widget/profile/seeker_profile_logout_button.dart';
import '../widget/profile/seeker_profile_menu_tile.dart';
import '../widget/profile/seeker_profile_section_header.dart';
import 'seeker_edit_profile_screen.dart';

class SeekerProfileScreen extends StatefulWidget {
  const SeekerProfileScreen({super.key});

  @override
  State<SeekerProfileScreen> createState() =>
      _SeekerProfileScreenState();
}

class _SeekerProfileScreenState extends State<SeekerProfileScreen> {
  SeekerProfileData _profile = const SeekerProfileData(
    name: 'Seeker Name',
    email: 'seeker@example.com',
    phone: '+880XXXXXXXXX',
    location: 'Your location',
  );

  Future<void> _editProfile() async {
    final result = await Navigator.push<SeekerProfileData>(
      context,
      MaterialPageRoute<SeekerProfileData>(
        builder: (_) => SeekerEditProfileScreen(
          profile: _profile,
        ),
      ),
    );

    if (!mounted || result == null) return;

    setState(() => _profile = result);

    AppSnackBar.show(
      context,
      message: 'Profile updated successfully!',
      type: SnackBarType.success,
    );
  }

  void
  _showLogoutDialog() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return SeekerLogoutDialog(
          onConfirm: () {
            Navigator.pop(dialogContext);

            AppSnackBar.show(
              context,
              message: 'Firebase logout will be connected soon.',
              type: SnackBarType.info,
            );
          },
        );
      },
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
      appBar: const CustomAppBar(
        title: 'My Profile',
        showBackButton: false,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              SeekerProfileHeader(
                name: _profile.name,
                email: _profile.email,
                phone: _profile.phone,
                location: _profile.location,
                onEdit: _editProfile,
              ),
              const SeekerProfileSectionHeader(
                title: 'Account Settings',
              ),
              SeekerProfileMenuTile(
                icon: Icons.location_on_outlined,
                title: 'My Address',
                subtitle: 'Manage your saved addresses',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    SeekerAddressScreen.name,
                  );
                },
              ),
              SeekerProfileMenuTile(
                icon: Icons.notifications_outlined,
                title: 'Notifications',
                subtitle: 'View your notifications',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    SeekerNotificationsScreen.name,
                  );
                },
              ),
              SeekerProfileMenuTile(
                icon: Icons.security_outlined,
                title: 'Privacy & Security',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    SeekerPrivacySecurityScreen.name,
                  );
                },
              ),
              const SeekerProfileSectionHeader(
                title: 'Others',
              ),
              SeekerProfileMenuTile(
                icon: Icons.support_agent_rounded,
                title: 'Help & Support',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    SeekerHelpSupportScreen.name,
                  );
                },
              ),
              SeekerProfileMenuTile(
                icon: Icons.info_outline_rounded,
                title: 'About ShareMeal',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    SeekerAboutScreen.name,
                  );
                },
              ),
              SeekerProfileMenuTile(
                icon: Icons.description_outlined,
                title: 'Terms & Conditions',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    SeekerTermsScreen.name,
                  );
                },
              ),
              SeekerProfileMenuTile(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Policy',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    SeekerPrivacyPolicyScreen.name,
                  );
                },
              ),

              const SizedBox(height: 20),

              const Divider(
                color: AppColors.borderColor,
              ),

              const SizedBox(height: 12),

              SeekerProfileLogoutButton(
                onPressed: _showLogoutDialog,
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
