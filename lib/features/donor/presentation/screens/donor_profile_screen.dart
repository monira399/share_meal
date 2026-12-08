
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';
import 'package:share_meal/shared/widgets/custom_app_bar.dart';
import 'package:share_meal/shared/widgets/responsive_content.dart';

import '../widgets/app_snack_bar.dart';
import 'donor_edit_profile_screen.dart';

class DonorProfileScreen extends StatefulWidget {
  const DonorProfileScreen({super.key});

  static const String name = '/donor_profile';

  @override
  State<DonorProfileScreen> createState() =>
      _DonorProfileScreenState();
}

class _DonorProfileScreenState extends State<DonorProfileScreen> {
  final ImagePicker _imagePicker = ImagePicker();

  File? _profileImage;

  Future<void> _pickProfileImage() async {
    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 800,
      );

      if (pickedFile == null || !mounted) return;

      setState(() {
        _profileImage = File(pickedFile.path);
      });
    } catch (e) {
      if (!mounted) return;

      AppSnackBar.show(
        context,
        message: 'Unable to select image. Please try again.',
        type: SnackBarType.error,
      );
    }
  }

  // Demo profile information
  String _donorName = 'Donor Name';
  String _email = 'donor@example.com';
  String _phone = '01XXXXXXXXX';
  String _location = 'Madhupur, Tangail, Bangladesh';

  Future<void> _openEditProfile() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => const DonorEditProfileScreen(),
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      _donorName = result['name'] ?? _donorName;
      _email = result['email'] ?? _email;
      _phone = result['phone'] ?? _phone;
      _location = result['address'] ?? _location;
    });

    AppSnackBar.show(
      context,
      message: 'Profile updated successfully.',
      type: SnackBarType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 16,
      tablet: 24,
      desktop: 28,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(
        title: 'My Profile',
      ),
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 700,
          child: ListView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 12,
            ),
            children: [
              _buildProfileHeader(),
              const SizedBox(height: 24),

              _buildDonationSummary(),

              const SizedBox(height: 28),

              _buildSectionTitle('Account'),
              const SizedBox(height: 12),

              _buildMenuCard(
                icon: Icons.person_outline,
                title: 'Personal Information',
                subtitle: 'Manage your name and contact details',
                onTap: _openEditProfile,
              ),

              _buildMenuCard(
                icon: Icons.location_on_outlined,
                title: 'Pickup Address',
                subtitle: 'Manage your donation pickup location',
                onTap: () => _showComingSoon(context),
              ),

              _buildMenuCard(
                icon: Icons.notifications_none,
                title: 'Notifications',
                subtitle: 'Manage your notification preferences',
                onTap: () => _showComingSoon(context),
              ),

              const SizedBox(height: 24),

              _buildSectionTitle('Support'),
              const SizedBox(height: 12),

              _buildMenuCard(
                icon: Icons.help_outline,
                title: 'Help & Support',
                subtitle: 'Get help with your donations',
                onTap: () => _showComingSoon(context),
              ),

              _buildMenuCard(
                icon: Icons.info_outline,
                title: 'About ShareMeal',
                subtitle: 'Learn more about our mission',
                onTap: () => _showAboutDialog(context),
              ),

              _buildMenuCard(
                icon: Icons.settings_outlined,
                title: 'Settings',
                subtitle: 'App preferences and settings',
                onTap: () => _showComingSoon(context),
              ),

              const SizedBox(height: 24),

              _buildLogoutButton(context),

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
          ),
        ),
      ),
    );
  }

  // Profile Header
  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(
                  color: AppColors.surfaceColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.secondaryColor,
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: _profileImage != null
                      ? Image.file(
                    _profileImage!,
                    width: 90,
                    height: 90,
                    fit: BoxFit.cover,
                  )
                      : const Icon(
                    Icons.person,
                    size: 52,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: InkWell(
                  onTap: _pickProfileImage,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.whiteColor,
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.camera_alt_outlined,
                      color: Colors.white,
                      size: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            _donorName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryColor,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            'Food Donor',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.secondaryTextColor,
            ),
          ),

          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: AppColors.selectedBackgroundColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.verified_outlined,
                  size: 16,
                  color: AppColors.primaryColor,
                ),
                SizedBox(width: 6),
                Text(
                  'Active Donor',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          const Divider(color: AppColors.borderColor),

          const SizedBox(height: 10),

          _buildContactRow(
            Icons.email_outlined,
            'Email Address',
            _email,
          ),

          const SizedBox(height: 14),

          _buildContactRow(
            Icons.phone_outlined,
            'Phone Number',
            _phone,
          ),

          const SizedBox(height: 14),

          _buildContactRow(
            Icons.location_on_outlined,
            'Location',
            _location,
          ),
        ],
      ),
    );
  }

  // Contact Information Row
  Widget _buildContactRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Row(
      children: [
        Container(
          height: 38,
          width: 38,
          decoration: BoxDecoration(
            color: AppColors.surfaceColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 19,
            color: AppColors.primaryColor,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.secondaryTextColor,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Donation Summary
  Widget _buildDonationSummary() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your Contribution',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              _buildSummaryItem(
                Icons.volunteer_activism_outlined,
                '12',
                'Total Donations',
              ),

              Container(
                height: 48,
                width: 1,
                color: Colors.white.withValues(alpha: 0.3),
              ),

              _buildSummaryItem(
                Icons.check_circle_outline,
                '8',
                'Completed',
              ),

              Container(
                height: 48,
                width: 1,
                color: Colors.white.withValues(alpha: 0.3),
              ),

              _buildSummaryItem(
                Icons.pending_actions_outlined,
                '4',
                'Active',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(
      IconData icon,
      String count,
      String label,
      ) {
    return Expanded(
      child: Column(
        children: [
          Icon(
            icon,
            color: AppColors.highlightColor,
            size: 23,
          ),

          const SizedBox(height: 8),

          Text(
            count,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  // Section Title
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: AppColors.primaryColor,
      ),
    );
  }

  // Menu Card
  Widget _buildMenuCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 5,
        ),
        leading: Container(
          height: 42,
          width: 42,
          decoration: BoxDecoration(
            color: AppColors.surfaceColor,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(
            icon,
            color: AppColors.primaryColor,
            size: 22,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColor,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.secondaryTextColor,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: AppColors.secondaryColor,
        ),
      ),
    );
  }

  // Logout Button
  Widget _buildLogoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton.icon(
        onPressed: () => _showLogoutDialog(context),
        icon: const Icon(Icons.logout, size: 19),
        label: const Text(
          'Log Out',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.red.shade700,
          side: BorderSide(
            color: Colors.red.shade200,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  // Coming Soon
  void _showComingSoon(BuildContext context) {
    AppSnackBar.show(
      context,
      message: 'This feature will be available soon.',
      type: SnackBarType.info,
    );
  }

  // About Dialog
  void _showAboutDialog(BuildContext context) {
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

  // Logout Dialog
  void _showLogoutDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Log Out'),
          content: const Text(
            'Are you sure you want to log out?',
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: AppColors.secondaryTextColor,
                ),
              ),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                _showComingSoon(context);
              },
              child: const Text(
                'Log Out',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
