
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/responsive_content.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../widgets/profile/donor_profile_content.dart';

class DonorProfileScreen extends StatelessWidget {
  const DonorProfileScreen({super.key});

  static const String name = '/donor_profile';

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 16,
      tablet: 24,
      desktop: 28,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(title: 'My Profile'),
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 700,
          child: DonorProfileContent(
            horizontalPadding: padding,
          ),
        ),
      ),
    );
  }
}
