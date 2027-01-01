
import 'package:flutter/material.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../../../../../shared/widgets/custom_app_bar.dart';
import '../../../donor/presentation/widgets/app_snack_bar.dart';
import '../../models/seeker_notification.dart';
import '../widget/notifications/notification_empty_state.dart';
import '../widget/notifications/notification_group.dart';


class SeekerNotificationsScreen extends StatefulWidget {
  const SeekerNotificationsScreen({super.key});

  static const String name = '/seeker-notifications';

  @override
  State<SeekerNotificationsScreen> createState() =>
      _SeekerNotificationsScreenState();
}

class _SeekerNotificationsScreenState
    extends State<SeekerNotificationsScreen> {
  late List<SeekerNotification> _notifications;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();

    _notifications = [
      SeekerNotification(
        id: '1',
        title: 'Request Approved!',
        message: 'Your food request for Fresh Vegetables has been approved.',
        type: NotificationType.requestApproved,
        date: now.subtract(const Duration(minutes: 15)),
      ),
      SeekerNotification(
        id: '2',
        title: 'New Food Available',
        message: 'A donor has shared fresh food near your location.',
        type: NotificationType.newFood,
        date: now.subtract(const Duration(hours: 2)),
      ),
      SeekerNotification(
        id: '3',
        title: 'Request Update',
        message: 'Your food pickup information has been updated.',
        type: NotificationType.requestUpdate,
        date: now.subtract(const Duration(days: 1)),
        isRead: true,
      ),
      SeekerNotification(
        id: '4',
        title: 'Request Rejected',
        message: 'Your previous food request was not approved.',
        type: NotificationType.requestRejected,
        date: now.subtract(const Duration(days: 1, hours: 2)),
        isRead: true,
      ),
    ];
  }

  void _markAsRead(SeekerNotification notification) {
    setState(() {
      _notifications = _notifications.map((item) {
        return item.id == notification.id
            ? item.copyWith(isRead: true)
            : item;
      }).toList();
    });
  }

  void _markAllAsRead() {
    setState(() {
      _notifications = _notifications
          .map((item) => item.copyWith(isRead: true))
          .toList();
    });

    AppSnackBar.show(
      context,
      message: 'All notifications marked as read.',
      type: SnackBarType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    final today = _notifications.where(
          (item) => item.date.day == DateTime.now().day &&
          item.date.month == DateTime.now().month &&
          item.date.year == DateTime.now().year,
    ).toList();

    final yesterday = _notifications.where(
          (item) =>
      item.date.year == DateTime.now().subtract(
        const Duration(days: 1),
      ).year &&
          item.date.month == DateTime.now().subtract(
            const Duration(days: 1),
          ).month &&
          item.date.day == DateTime.now().subtract(
            const Duration(days: 1),
          ).day,
    ).toList();

    final unreadCount =
        _notifications.where((item) => !item.isRead).length;

    final horizontalPadding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 16.0,
      tablet: 28.0,
      desktop: 40.0,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(
        title: 'Notifications',
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllAsRead,
              child: const Text(
                'Mark all read',
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
            ),
            child: _notifications.isEmpty
                ? const NotificationEmptyState()
                : ListView(
              children: [
                if (unreadCount > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(
                      '$unreadCount unread notifications',
                      style: const TextStyle(
                        color: AppColors.secondaryTextColor,
                        fontSize: 13,
                      ),
                    ),
                  ),
                NotificationGroup(
                  title: 'Today',
                  notifications: today,
                  onTap: _markAsRead,
                ),
                NotificationGroup(
                  title: 'Yesterday',
                  notifications: yesterday,
                  onTap: _markAsRead,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
