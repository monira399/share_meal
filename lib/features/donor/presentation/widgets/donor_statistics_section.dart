import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';

class DonorStatisticsSection extends StatelessWidget {
  const DonorStatisticsSection({super.key});

  @override
  Widget build(BuildContext context) {
    double space(double m, double t, double d) =>
        ResponsiveHelper.responsiveSpacing(context, mobile: m, tablet: t, desktop: d);
    double font(double m, double t, double d) =>
        ResponsiveHelper.responsiveFontSize(context, mobile: m, tablet: t, desktop: d);

    Widget statCard({required IconData icon, required String value, required String label}) {
      return Container(
        padding: EdgeInsets.all(space(12, 16, 20)),
        decoration: BoxDecoration(
          color: AppColors.surfaceColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.secondaryColor.withValues(alpha: 0.25)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(color: AppColors.highlightColor.withValues(alpha: 0.45), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: AppColors.primaryColor, size: font(20, 22, 24)),
            ),
            SizedBox(height: space(12, 14, 16)),
            Text(value, style: TextStyle(fontSize: font(23, 26, 28), fontWeight: FontWeight.bold, color: AppColors.primaryColor)),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: font(10, 12, 13), height: 1.4, color: Colors.grey.shade700, fontWeight: FontWeight.w500)),
          ],
        ),
      );
    }

    return Row(
      children: [
        Expanded(child: statCard(icon: Icons.volunteer_activism_rounded, value: '25', label: 'Total Donations')),
        SizedBox(width: space(10, 14, 18)),
        Expanded(child: statCard(icon: Icons.check_circle_outline_rounded, value: '10', label: 'Successful Donations')),
      ],
    );
  }
}