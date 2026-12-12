

import 'package:flutter/material.dart';

import '../../../../../../app/theme/app_colors.dart';
import '../../../../../../core/utils/responsive_helper.dart';
import '../../data/models/notification_model.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final NotificationModel notification;
  final VoidCallback onTap;

  IconData get _icon {
    switch (notification.type) {
      case 'reservation':
        return Icons.notifications_active_outlined;
      case 'approved':
        return Icons.check_circle_outline;
      case 'reminder':
        return Icons.access_time_outlined;
      case 'completed':
        return Icons.volunteer_activism_outlined;
      case 'rejected':
        return Icons.cancel_outlined;
      default:
        return Icons.notifications_none;
    }
  }

  String get _timeLabel {
    final difference = DateTime.now().difference(
      notification.createdAt,
    );

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    }
    if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    }
    if (difference.inDays == 1) return 'Yesterday';

    return '${difference.inDays} days ago';
  }

  @override
  Widget build(BuildContext context) {
    final iconSize = ResponsiveHelper.responsiveValue(
      context,
      mobile: 44.0,
      tablet: 48.0,
      desktop: 52.0,
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: ResponsiveHelper.responsivePadding(
          context,
          mobile: 12,
          tablet: 16,
          desktop: 18,
        ),
        decoration: BoxDecoration(
          color: notification.isRead
              ? AppColors.whiteColor
              : AppColors.surfaceColor.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: notification.isRead
                ? AppColors.borderColor
                : AppColors.primaryColor.withValues(alpha: 0.35),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: iconSize,
              width: iconSize,
              decoration: BoxDecoration(
                color: AppColors.surfaceColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                _icon,
                size: ResponsiveHelper.responsiveFontSize(
                  context,
                  mobile: 22,
                  tablet: 24,
                  desktop: 26,
                ),
                color: AppColors.primaryColor,
              ),
            ),
            SizedBox(
              width: ResponsiveHelper.responsiveSpacing(
                context,
                mobile: 10,
                tablet: 12,
                desktop: 14,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: TextStyle(
                            fontSize: ResponsiveHelper.responsiveFontSize(
                              context,
                              mobile: 13,
                              tablet: 14,
                              desktop: 15,
                            ),
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                      if (!notification.isRead)
                        Container(
                          height: 8,
                          width: 8,
                          margin: const EdgeInsets.only(
                            top: 5,
                            left: 6,
                          ),
                          decoration: const BoxDecoration(
                            color: AppColors.primaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(
                    height: ResponsiveHelper.responsiveSpacing(
                      context,
                      mobile: 5,
                      tablet: 6,
                      desktop: 7,
                    ),
                  ),
                  Text(
                    notification.body,
                    style: TextStyle(
                      fontSize: ResponsiveHelper.responsiveFontSize(
                        context,
                        mobile: 12,
                        tablet: 13,
                        desktop: 14,
                      ),
                      height: 1.45,
                      color: AppColors.secondaryTextColor,
                    ),
                  ),
                  SizedBox(
                    height: ResponsiveHelper.responsiveSpacing(
                      context,
                      mobile: 8,
                      tablet: 9,
                      desktop: 10,
                    ),
                  ),
                  Text(
                    _timeLabel,
                    style: TextStyle(
                      fontSize: ResponsiveHelper.responsiveFontSize(
                        context,
                        mobile: 10,
                        tablet: 11,
                        desktop: 12,
                      ),
                      fontWeight: FontWeight.w600,
                      color: AppColors.secondaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
