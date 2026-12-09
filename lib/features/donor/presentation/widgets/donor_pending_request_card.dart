import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';
import 'donor_content_card.dart';
import 'donor_status_badge.dart';

class DonorPendingRequestCard extends StatelessWidget {
  const DonorPendingRequestCard({super.key, required this.onViewRequests});

  final VoidCallback onViewRequests;

  @override
  Widget build(BuildContext context) {
    double space(double m, double t, double d) =>
        ResponsiveHelper.responsiveSpacing(context, mobile: m, tablet: t, desktop: d);
    double font(double m, double t, double d) =>
        ResponsiveHelper.responsiveFontSize(context, mobile: m, tablet: t, desktop: d);

    return DonorContentCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Food Reservation Request', style: TextStyle(fontSize: font(13, 14, 15), fontWeight: FontWeight.bold)),
          SizedBox(height: space(12, 14, 16)),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              DonorStatusBadge(
                label: 'Pending',
                backgroundColor: AppColors.highlightColor.withValues(alpha: 0.25),
                textColor: Colors.brown.shade700,
              ),
              Text('Awaiting approval', style: TextStyle(fontSize: font(11, 12, 13), color: Colors.grey.shade600)),
            ],
          ),
          SizedBox(height: space(12, 14, 16)),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onViewRequests,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryColor,
                side: BorderSide(color: AppColors.primaryColor.withValues(alpha: 0.4)),
              ),
              child: const Text('View Requests'),
            ),
          ),
        ],
      ),
    );
  }
}