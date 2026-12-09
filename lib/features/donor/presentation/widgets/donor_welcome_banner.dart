import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';
import '../screens/donor_post_food_screen.dart';

class DonorWelcomeBanner extends StatelessWidget {
  const DonorWelcomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    double space(double m, double t, double d) =>
        ResponsiveHelper.responsiveSpacing(context, mobile: m, tablet: t, desktop: d);
    double font(double m, double t, double d) =>
        ResponsiveHelper.responsiveFontSize(context, mobile: m, tablet: t, desktop: d);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(space(18, 22, 26)),
      decoration: BoxDecoration(color: AppColors.primaryColor, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Share Kindness, Share Food ❤️', style: TextStyle(fontSize: font(17, 19, 21), fontWeight: FontWeight.bold, color: Colors.white)),
          SizedBox(height: space(10, 12, 14)),
          Text("Your kindness can make someone’s day better.", style: TextStyle(fontSize: font(13, 14, 15), fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 8),
          Text('Have surplus food? Let someone enjoy it instead of wasting it.', style: TextStyle(fontSize: font(12, 13, 14), height: 1.5, color: Colors.white.withValues(alpha: 0.85))),
          SizedBox(height: space(18, 20, 22)),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, DonorPostFoodScreen.name),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.highlightColor,
                foregroundColor: AppColors.primaryColor,
                elevation: 0,
                padding: EdgeInsets.symmetric(vertical: space(13, 14, 15)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.add_rounded, size: 21),
              label: Text('Donate Food', style: TextStyle(fontSize: font(13, 14, 15), fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}