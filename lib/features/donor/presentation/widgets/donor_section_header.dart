import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';

class DonorSectionHeader extends StatelessWidget {
  const DonorSectionHeader({super.key, required this.title, this.onSeeAll});

  final String title;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    final titleWidget = Text(
      title,
      style: TextStyle(
        fontSize: ResponsiveHelper.responsiveFontSize(context, mobile: 16, tablet: 18, desktop: 19),
        fontWeight: FontWeight.bold,
        color: AppColors.primaryColor,
      ),
    );

    if (onSeeAll == null) return titleWidget;

    return Row(
      children: [
        Expanded(child: titleWidget),
        TextButton(
          onPressed: onSeeAll,
          style: TextButton.styleFrom(foregroundColor: AppColors.primaryColor),
          child: Text(
            'See All',
            style: TextStyle(
              fontSize: ResponsiveHelper.responsiveFontSize(context, mobile: 12, tablet: 13, desktop: 14),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}