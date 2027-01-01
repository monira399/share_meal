
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';

class DonorNotificationCard extends StatelessWidget {
  const DonorNotificationCard({
    super.key,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    required this.isRead,
    required this.onTap,
  });

  final String title;
  final String message;
  final String time;
  final String type;
  final bool isRead;
  final VoidCallback onTap;

  IconData get notificationIcon {
    switch (type) {
      case 'request':
        return Icons.restaurant_outlined;
      case 'approved':
        return Icons.check_circle_outline_rounded;
      case 'rejected':
        return Icons.cancel_outlined;
      case 'cancelled':
        return Icons.event_busy_outlined;
      case 'completed':
        return Icons.volunteer_activism_outlined;
      default:
        return Icons.notifications_none_rounded;
    }
  }

  Color get notificationColor {
    switch (type) {
      case 'approved':
      case 'completed':
        return AppColors.primaryColor;
      case 'rejected':
      case 'cancelled':
        return Colors.red.shade600;
      default:
        return AppColors.secondaryColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isRead ? AppColors.whiteColor : AppColors.selectedBackgroundColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isRead
                  ? AppColors.borderColor
                  : AppColors.primaryColor.withValues(alpha: 0.25),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  color: notificationColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  notificationIcon,
                  color: notificationColor,
                  size: 23,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      message,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        color: AppColors.secondaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.greyColor,
                      ),
                    ),
                  ],
                ),
              ),
              if (!isRead)
                Container(
                  height: 9,
                  width: 9,
                  margin: const EdgeInsets.only(top: 5, left: 8),
                  decoration: const BoxDecoration(
                    color: AppColors.highlightColor,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
