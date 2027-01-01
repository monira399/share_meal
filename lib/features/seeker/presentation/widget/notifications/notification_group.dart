
import 'package:flutter/material.dart';
import '../../../models/seeker_notification.dart';
import 'notification_card.dart';

class NotificationGroup extends StatelessWidget {
  const NotificationGroup({
    super.key,
    required this.title,
    required this.notifications,
    required this.onTap,
  });

  final String title;
  final List<SeekerNotification> notifications;
  final ValueChanged<SeekerNotification> onTap;

  @override
  Widget build(BuildContext context) {
    if (notifications.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12, top: 18),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF244B3C),
            ),
          ),
        ),
        ...notifications.map(
              (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: NotificationCard(
              notification: item,
              onTap: () => onTap(item),
            ),
          ),
        ),
      ],
    );
  }
}

