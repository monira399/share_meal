
import 'package:flutter/material.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../models/seeker_notification.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final SeekerNotification notification;
  final VoidCallback onTap;

  IconData get _icon {
    switch (notification.type) {
      case NotificationType.requestApproved:
        return Icons.check_circle_outline;
      case NotificationType.requestRejected:
        return Icons.cancel_outlined;
      case NotificationType.newFood:
        return Icons.restaurant_outlined;
      case NotificationType.requestUpdate:
        return Icons.notifications_active_outlined;
    }
  }

  Color get _iconColor {
    switch (notification.type) {
      case NotificationType.requestApproved:
        return AppColors.secondaryColor;
      case NotificationType.requestRejected:
        return Colors.redAccent;
      case NotificationType.newFood:
        return AppColors.highlightColor;
      case NotificationType.requestUpdate:
        return AppColors.primaryColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: notification.isRead
          ? AppColors.whiteColor
          : AppColors.selectedBackgroundColor,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 23,
                backgroundColor: AppColors.iconBackgroundColor,
                child: Icon(_icon, color: _iconColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: const TextStyle(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      notification.message,
                      style: const TextStyle(
                        color: AppColors.secondaryTextColor,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      '${notification.date.hour.toString().padLeft(2, '0')}:${notification.date.minute.toString().padLeft(2, '0')}',
                      style: const TextStyle(
                        color: AppColors.secondaryTextColor,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              if (!notification.isRead)
                Container(
                  width: 9,
                  height: 9,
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
