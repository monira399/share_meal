
import 'package:flutter/material.dart';

import '../../../../../../app/theme/app_colors.dart';
import '../../../../../../core/utils/responsive_helper.dart';
import '../../../../../../shared/widgets/responsive_content.dart';
import '../../data/models/notification_model.dart';
import '../../data/models/notification_preferences.dart';
import '../widgets/notification_card.dart';
import '../widgets/notification_empty_state.dart';
import '../widgets/notification_filter_tabs.dart';
import '../widgets/notification_settings_sheet.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  static const String name = '/notifications';

  @override
  State<NotificationScreen> createState() =>
      _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  String _selectedFilter = 'All';

  NotificationPreferences _preferences =
  const NotificationPreferences();

  final List<NotificationModel> _notifications = [
    NotificationModel(
      id: '1',
      userId: 'demo_user',
      title: 'New Reservation Request',
      body: 'Someone has requested your Fresh Vegetable Rice donation.',
      type: 'reservation',
      createdAt: DateTime.now().subtract(
        const Duration(minutes: 10),
      ),
      isRead: false,
      relatedPostId: 'post_001',
      relatedRequestId: 'request_001',
    ),
    NotificationModel(
      id: '2',
      userId: 'demo_user',
      title: 'Reservation Approved',
      body: 'Your reservation request has been approved successfully.',
      type: 'approved',
      createdAt: DateTime.now().subtract(
        const Duration(hours: 2),
      ),
      isRead: false,
      relatedPostId: 'post_002',
      relatedRequestId: 'request_002',
    ),
    NotificationModel(
      id: '3',
      userId: 'demo_user',
      title: 'Pickup Reminder',
      body: 'Your scheduled food pickup is coming up. Please be on time.',
      type: 'reminder',
      createdAt: DateTime.now().subtract(
        const Duration(hours: 5),
      ),
      isRead: true,
      relatedPostId: 'post_003',
      relatedRequestId: 'request_003',
    ),
    NotificationModel(
      id: '4',
      userId: 'demo_user',
      title: 'Donation Completed',
      body: 'Your food donation has been successfully completed. Thank you!',
      type: 'completed',
      createdAt: DateTime.now().subtract(
        const Duration(days: 1),
      ),
      isRead: true,
      relatedPostId: 'post_004',
    ),
    NotificationModel(
      id: '5',
      userId: 'demo_user',
      title: 'Reservation Rejected',
      body: 'A reservation request for your donation was rejected.',
      type: 'rejected',
      createdAt: DateTime.now().subtract(
        const Duration(days: 2),
      ),
      isRead: true,
      relatedPostId: 'post_005',
      relatedRequestId: 'request_005',
    ),
  ];

  List<NotificationModel> get _filteredNotifications {
    if (_selectedFilter == 'Unread') {
      return _notifications
          .where((notification) => !notification.isRead)
          .toList();
    }

    return _notifications;
  }

  int get _unreadCount {
    return _notifications
        .where((notification) => !notification.isRead)
        .length;
  }

  void _markAsRead(String id) {
    final index = _notifications.indexWhere(
          (notification) => notification.id == id,
    );

    if (index == -1 || _notifications[index].isRead) return;

    setState(() {
      _notifications[index] = _notifications[index].copyWith(
        isRead: true,
      );
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (int i = 0; i < _notifications.length; i++) {
        _notifications[i] = _notifications[i].copyWith(
          isRead: true,
        );
      }
    });
  }

  Future<void> _openSettings() async {
    final updatedPreferences =
    await showModalBottomSheet<NotificationPreferences>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 600),
      backgroundColor: AppColors.backgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (_) {
        return NotificationSettingsSheet(
          initialPreferences: _preferences,
        );
      },
    );

    if (!mounted || updatedPreferences == null) return;

    setState(() {
      _preferences = updatedPreferences;
    });
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 16,
      tablet: 24,
      desktop: 28,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('Notifications'),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: _openSettings,
            tooltip: 'Notification Settings',
            icon: const Icon(Icons.settings_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 750,
          child: Column(
            children: [
              _buildHeader(horizontalPadding),
              Expanded(
                child: _filteredNotifications.isEmpty
                    ? const NotificationEmptyState()
                    : _buildNotificationList(horizontalPadding),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(double horizontalPadding) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        ResponsiveHelper.responsiveSpacing(
          context,
          mobile: 16,
          tablet: 20,
          desktop: 24,
        ),
        horizontalPadding,
        12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Stay Updated',
                      style: TextStyle(
                        fontSize: ResponsiveHelper.responsiveFontSize(
                          context,
                          mobile: 18,
                          tablet: 20,
                          desktop: 22,
                        ),
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Here are your latest updates and activities.',
                      style: TextStyle(
                        fontSize: ResponsiveHelper.responsiveFontSize(
                          context,
                          mobile: 12,
                          tablet: 13,
                          desktop: 14,
                        ),
                        color: AppColors.secondaryTextColor,
                      ),
                    ),
                  ],
                ),
              ),
              if (_unreadCount > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '$_unreadCount New',
                    style: const TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(
            height: ResponsiveHelper.responsiveSpacing(
              context,
              mobile: 14,
              tablet: 18,
              desktop: 20,
            ),
          ),
          Row(
            children: [
              Expanded(
                child: NotificationFilterTabs(
                  selectedFilter: _selectedFilter,
                  onFilterChanged: (filter) {
                    setState(() {
                      _selectedFilter = filter;
                    });
                  },
                ),
              ),
              if (_unreadCount > 0)
                TextButton(
                  onPressed: _markAllAsRead,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primaryColor,
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                  ),
                  child: const Text(
                    'Mark all read',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationList(double horizontalPadding) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        4,
        horizontalPadding,
        24,
      ),
      itemCount: _filteredNotifications
        .length,
      separatorBuilder: (_, _) => SizedBox(
        height: ResponsiveHelper.responsiveSpacing(
          context,
          mobile: 10,
          tablet: 14,
          desktop: 16,
        ),
      ),
      itemBuilder: (context, index) {
        final notification = _filteredNotifications[index];

        return NotificationCard(
          notification: notification,
          onTap: () => _markAsRead(notification.id),
        );
      },
    );
  }
}
