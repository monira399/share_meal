import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';
import 'donor_content_card.dart';
import 'donor_status_badge.dart';

class DonorActivePostCard extends StatelessWidget {
  const DonorActivePostCard({super.key});

  @override
  Widget build(BuildContext context) {
    final font = (double m, double t, double d) =>
        ResponsiveHelper.responsiveFontSize(context, mobile: m, tablet: t, desktop: d);

    return DonorContentCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(color: AppColors.surfaceColor, borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.restaurant_rounded, color: AppColors.primaryColor, size: font(21, 23, 25)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Rice & Vegetable Curry', style: TextStyle(fontSize: font(13, 14, 15), fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text('Food donation post', style: TextStyle(fontSize: font(11, 12, 13), color: Colors.grey.shade600)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const DonorStatusBadge(label: 'Active', backgroundColor: AppColors.highlightColor, textColor: AppColors.primaryColor),
        ],
      ),
    );
  }
}