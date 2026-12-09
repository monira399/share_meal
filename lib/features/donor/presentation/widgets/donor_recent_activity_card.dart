import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';
import 'donor_content_card.dart';

class DonorRecentActivityCard extends StatelessWidget {
  const DonorRecentActivityCard({super.key});

  @override
  Widget build(BuildContext context) {
    final font = (double m, double t, double d) =>
        ResponsiveHelper.responsiveFontSize(context, mobile: m, tablet: t, desktop: d);

    return DonorContentCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.surfaceColor, borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.check_circle_outline_rounded, color: AppColors.primaryColor, size: font(20, 22, 24)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Donation activity updates', style: TextStyle(fontSize: font(12, 13, 14), fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text('Your donation activities will appear here.', style: TextStyle(fontSize: font(11, 12, 13), color: Colors.grey.shade600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}