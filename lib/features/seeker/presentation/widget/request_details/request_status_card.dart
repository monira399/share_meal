
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';

class RequestStatusCard extends StatelessWidget {
  const RequestStatusCard({
    super.key,
    required this.status,
    required this.requestId,
  });

  final String status;
  final String requestId;

  Color get _statusColor {
    switch (status.toLowerCase()) {
      case 'approved':
        return AppColors.primaryColor;
      case 'completed':
        return AppColors.secondaryColor;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.orange.shade700;
    }
  }

  Color get _statusBackground {
    switch (status.toLowerCase()) {
      case 'approved':
        return AppColors.highlightColor;
      case 'completed':
        return AppColors.surfaceColor;
      case 'rejected':
        return const Color(0xFFFFE8E8);
      default:
        return const Color(0xFFFFF3DF);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.receipt_long_rounded,
            color: AppColors.primaryColor,
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Request Status',
                  style: TextStyle(
                    color: AppColors.secondaryTextColor,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  requestId,
                  style: const TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: _statusBackground,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: _statusColor,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
