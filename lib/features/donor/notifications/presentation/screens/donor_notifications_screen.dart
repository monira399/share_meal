
import 'package:flutter/material.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../../../../../shared/widgets/custom_app_bar.dart';
import '../widgets/donor_notification_card.dart';

class DonorNotificationsScreen extends StatefulWidget {
  const DonorNotificationsScreen({super.key});

  static const String name = '/donor-notifications';

  @override
  State<DonorNotificationsScreen> createState() =>
      _DonorNotificationsScreenState();
}

class _DonorNotificationsScreenState
    extends State<DonorNotificationsScreen> {
  String selectedFilter = 'All';

  final List<Map<String, dynamic>> notifications = [
    {
      'title': 'New Reservation Request',
      'message': 'Rahim Ahmed requested your Vegetable Rice.',
      'time': '2 min ago',
      'type': 'request',
      'isRead': false,
    },
    {
      'title': 'Request Approved',
      'message': 'Your reservation request has been approved.',
      'time': '1 hour ago',
      'type': 'approved',
      'isRead': false,
    },
    {
      'title': 'Request Cancelled',
      'message': 'A seeker cancelled their reservation request.',
      'time': '3 hours ago',
      'type': 'cancelled',
      'isRead': true,
    },
    {
      'title': 'Food Successfully Donated',
      'message': 'Your food donation has been completed.',
      'time': 'Yesterday',
      'type': 'completed',
      'isRead': true,
    },
    {
      'title': 'Request Rejected',
      'message': 'A reservation request was rejected.',
      'time': '2 days ago',
      'type': 'rejected',
      'isRead': true,
    },
  ];

  int get unreadCount =>
      notifications.where((item) => item['isRead'] == false).length;

  List<Map<String, dynamic>> get filteredNotifications {
    if (selectedFilter == 'Unread') {
      return notifications
          .where((item) => item['isRead'] == false)
          .toList();
    }

    return notifications;
  }

  void markAllAsRead() {
    setState(() {
      for (final notification in notifications) {
        notification['isRead'] = true;
      }
    });
  }

  void markAsRead(int index) {
    setState(() {
      filteredNotifications[index]['isRead'] = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 16.0,
      tablet: 28.0,
      desktop: 40.0,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(
        title: 'Notifications',
        centerTitle: false,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 20,
            ),
            child: Column(
              children: [
                _buildHeader(),
                const SizedBox(height: 20),
                _buildFilters(),
                const SizedBox(height: 16),
                Expanded(
                  child: filteredNotifications.isEmpty
                      ? _buildEmptyState()
                      : ListView.separated(
                    itemCount: filteredNotifications.length,
                    separatorBuilder: (_, _) =>
                    const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final notification =
                      filteredNotifications[index];

                      return DonorNotificationCard(
                        title: notification['title'],
                        message: notification['message'],
                        time: notification['time'],
                        type: notification['type'],
                        isRead: notification['isRead'],
                        onTap: () => markAsRead(index),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Stay Updated',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                '$unreadCount unread notifications',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.secondaryTextColor,
                ),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: unreadCount == 0 ? null : markAllAsRead,
          child: const Text(
            'Mark all as read',
            style: TextStyle(
              color: AppColors.primaryColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFilters() {
    return Row(
      children: ['All', 'Unread'].map((filter) {
        final isSelected = selectedFilter == filter;

        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: ChoiceChip(
            label: Text(filter),
            selected: isSelected,
            showCheckmark: false,
            onSelected: (_) {
              setState(() => selectedFilter = filter);
            },
            backgroundColor: AppColors.whiteColor,
            selectedColor: AppColors.selectedBackgroundColor,
            side: BorderSide(
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.borderColor,
            ),
            labelStyle: TextStyle(
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.secondaryTextColor,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.notifications_none_rounded,
            size: 58,
            color: AppColors.secondaryColor,
          ),
          const SizedBox(height: 12),
          const Text(
            'No notifications yet',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'You are all caught up!',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.secondaryTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
