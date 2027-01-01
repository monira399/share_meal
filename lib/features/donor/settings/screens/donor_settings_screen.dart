
import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/responsive_content.dart';
import '../../../../core/utils/responsive_helper.dart';

class DonorSettingsScreen extends StatelessWidget {
  const DonorSettingsScreen({super.key});
  static const String name = '/donor-settings';

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveHelper.responsiveSpacing(
      context, mobile: 16, tablet: 24, desktop: 28,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(title: 'Settings'),
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 700,
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              const _Section(title: 'Preferences', items: [
                _Item(Icons.language_outlined, 'Language',
                    'Choose your preferred language'),
              ]),
              const SizedBox(height: 24),
              _Section(title: 'Privacy & Security', items: [
                _Item(Icons.lock_outline, 'Change Password',
                    'Update your account password',
                    route: '/donor-change-password'),
                _Item(Icons.privacy_tip_outlined, 'Privacy Policy',
                    'Learn how we protect your data'),
              ]),
              const SizedBox(height: 24),
              const _Section(title: 'About', items: [
                _Item(Icons.info_outline, 'App Version',
                    'ShareMeal v1.0.0', showArrow: false),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.items});
  final String title;
  final List<_Item> items;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: const TextStyle(
        fontSize: 17, fontWeight: FontWeight.w700,
        color: AppColors.primaryColor,
      )),
      const SizedBox(height: 12),
      ...items,
    ],
  );
}

class _Item extends StatelessWidget {
  const _Item(this.icon, this.title, this.subtitle,
      {this.showArrow = true, this.route});

  final IconData icon;
  final String title, subtitle;
  final bool showArrow;
  final String? route;

  @override
  Widget build(BuildContext context) => Card(
    elevation: 0,
    color: AppColors.whiteColor,
    margin: const EdgeInsets.only(bottom: 10),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: const BorderSide(color: AppColors.borderColor),
    ),
    child: ListTile(
      onTap: route == null
          ? null
          : () => Navigator.pushNamed(context, route!),
      leading: Icon(icon, color: AppColors.primaryColor),
      title: Text(title, style: const TextStyle(
        fontSize: 14, fontWeight: FontWeight.w600,
        color: AppColors.primaryColor,
      )),
      subtitle: Text(subtitle, style: const TextStyle(
        fontSize: 12, color: AppColors.secondaryTextColor,
      )),
      trailing: showArrow
          ? const Icon(Icons.arrow_forward_ios_rounded,
          size: 15, color: AppColors.secondaryTextColor)
          : null,
    ),
  );
}
