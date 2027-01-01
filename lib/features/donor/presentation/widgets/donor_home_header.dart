
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';
import '../../../seeker/presentation/widget/seeker_bottom_nav_bar.dart';

class DonorHomeHeader extends StatelessWidget {
  const DonorHomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    double font(double m, double t, double d) =>
        ResponsiveHelper.responsiveFontSize(
          context,
          mobile: m,
          tablet: t,
          desktop: d,
        );

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ShareMeal',
                style: TextStyle(
                  fontSize: font(14, 15, 16),
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Hello, Donor! 👋',
                style: TextStyle(
                  fontSize: font(21, 23, 25),
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Welcome back to ShareMeal',
                style: TextStyle(
                  fontSize: font(12, 13, 14),
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Switch to Seeker',
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              SeekerBottomNavBar.name,
                  (route) => false,
            );
          },
          style: IconButton.styleFrom(
            backgroundColor: AppColors.iconBackgroundColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          icon: Icon(
            Icons.swap_horiz_rounded,
            size: font(23, 25, 27),
            color: AppColors.primaryColor,
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          tooltip: 'Notifications',
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Notifications coming soon!'),
              ),
            );
          },
          style: IconButton.styleFrom(
            backgroundColor: AppColors.surfaceColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          icon: Icon(
            Icons.notifications_none_rounded,
            size: font(23, 25, 27),
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }
}
