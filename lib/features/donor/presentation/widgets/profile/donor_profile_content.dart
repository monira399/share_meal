
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../app/theme/app_colors.dart';
import '../../../../../features/donor/presentation/widgets/app_snack_bar.dart';
import '../../../notifications/presentation/screens/donor_notifications_screen.dart';
import '../../../settings/screens/donor_settings_screen.dart';
import '../../screens/donor_edit_profile_screen.dart';
import 'donor_profile_header.dart';
import 'donor_donation_summary.dart';
import 'donor_profile_menu_card.dart';
import 'donor_profile_menu_section.dart';
import 'donor_profile_logout_button.dart';

class DonorProfileContent extends StatefulWidget {
  const DonorProfileContent({
    super.key,
    required this.horizontalPadding,
  });

  final double horizontalPadding;

  @override
  State<DonorProfileContent> createState() =>
      _DonorProfileContentState();
}

class _DonorProfileContentState extends State<DonorProfileContent> {
  final ImagePicker imagePicker = ImagePicker();

  File? profileImage;
  String donorName = 'Donor Name';
  String email = 'donor@example.com';
  String phone = '01XXXXXXXXX';
  String location = 'Madhupur, Tangail, Bangladesh';

  Future<void> _pickImage() async {
    try {
      final image = await imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 800,
      );
      if (image == null || !mounted) return;
      setState(() => profileImage = File(image.path));
    } catch (e) {
      if (!mounted) return;
      _showMessage('Unable to select image.', SnackBarType.error);
    }
  }

  Future<void> _editProfile() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (_) => const DonorEditProfileScreen(),
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      donorName = result['name'] ?? donorName;
      email = result['email'] ?? email;
      phone = result['phone'] ?? phone;
      location = result['address'] ?? location;
    });

    _showMessage('Profile updated successfully.', SnackBarType.success);
  }

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const DonorNotificationsScreen(),
      ),
    );
  }

  void _showMessage(String message, SnackBarType type) {
    AppSnackBar.show(context, message: message, type: type);
  }

  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: 'ShareMeal',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.volunteer_activism,
        color: AppColors.primaryColor,
        size: 36,
      ),
      children: const [
        Text(
          'ShareMeal connects food donors with people who need food. '
              'Together, we can reduce food waste and help our community.',
        ),
      ],
    );
  }

  Widget _menu({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return DonorProfileMenuCard(
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: widget.horizontalPadding,
        vertical: 12,
      ),
      children: [
        DonorProfileHeader(
          name: donorName,
          email: email,
          phone: phone,
          location: location,
          profileImage: profileImage,
          onImageTap: _pickImage,
        ),
        const SizedBox(height: 24),
        const DonorDonationSummary(),
        const SizedBox(height: 28),
        DonorProfileMenuSection(
          title: 'Account',
          children: [
            _menu(
              icon: Icons.person_outline,
              title: 'Personal Information',
              subtitle: 'Manage your name and contact details',
              onTap: _editProfile,
            ),
            _menu(
              icon: Icons.location_on_outlined,
              title: 'Pickup Address',
              subtitle: 'Manage your donation pickup location',
              onTap: () => _showMessage(
                'This feature will be available soon.',
                SnackBarType.info,
              ),
            ),
            _menu(
              icon: Icons.notifications_none,
              title: 'Notifications',
              subtitle: 'Manage your notification preferences',
              onTap: _openNotifications,
            ),
          ],
        ),
        const SizedBox(height: 24),
        DonorProfileMenuSection(
          title: 'Support',
          children: [
            _menu(
              icon: Icons.help_outline,
              title: 'Help & Support',
              subtitle: 'Get help with your donations',
              onTap: () => _showMessage(
                'This feature will be available soon.',
                SnackBarType.info,
              ),
            ),
            _menu(
              icon: Icons.info_outline,
              title: 'About ShareMeal',
              subtitle: 'Learn more about our mission',
              onTap: _showAboutDialog,
            ),
            _menu(
              icon: Icons.settings_outlined,
              title: 'Settings',
              subtitle: 'App preferences and settings',
              onTap: () {
                Navigator.pushNamed(
                  context,
                  DonorSettingsScreen.name,
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 24),
        DonorProfileLogoutButton(
          onLogout: () => _showMessage(
            'Logout will be connected with Firebase.',
            SnackBarType.info,
          ),
        ),
        const SizedBox(height: 20),
        const Center(
          child: Text(
            'ShareMeal v1.0.0',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.secondaryTextColor,
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
