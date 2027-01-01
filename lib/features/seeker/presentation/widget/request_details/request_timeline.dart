
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';

class RequestTimeline extends StatelessWidget {
  const RequestTimeline({
    super.key,
    required this.requestDate,
    required this.status,
  });

  final String requestDate;
  final String status;

  @override
  Widget build(BuildContext context) {
    final approved = status.toLowerCase() == 'approved' ||
        status.toLowerCase() == 'completed';
    final rejected = status.toLowerCase() == 'rejected';
    final completed = status.toLowerCase() == 'completed';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Request Timeline',
            style: TextStyle(
              color: AppColors.primaryColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          _TimelineItem(
            title: 'Request Submitted',
            date: requestDate,
            active: true,
          ),
          _TimelineItem(
            title: rejected ? 'Request Rejected' : 'Request Approved',
            date: approved || rejected ? 'Status updated' : 'Waiting for donor',
            active: approved || rejected,
          ),
          _TimelineItem(
            title: 'Food Collected',
            date: completed ? 'Completed' : 'Not completed yet',
            active: completed,
            isLast: true,
          ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({
    required this.title,
    required this.date,
    required this.active,
    this.isLast = false,
  });

  final String title;
  final String date;
  final bool active;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Icon(
                active ? Icons.check_circle : Icons.radio_button_unchecked,
                color: active
                    ? AppColors.secondaryColor
                    : AppColors.greyColor,
                size: 20,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AppColors.borderColor,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: const TextStyle(
                      color: AppColors.secondaryTextColor,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
