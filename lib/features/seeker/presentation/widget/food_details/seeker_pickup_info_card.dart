
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';

class SeekerPickupInfoCard extends StatelessWidget {
  const SeekerPickupInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pickup Information',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
          SizedBox(height: 18),
          _PickupInfoRow(
            icon: Icons.location_on_outlined,
            title: 'Pickup Location',
            value: 'Location will be shared by donor',
          ),
          SizedBox(height: 18),
          _PickupInfoRow(
            icon: Icons.access_time_rounded,
            title: 'Pickup Time',
            value: 'Confirm after request approval',
          ),
          SizedBox(height: 18),
          _PickupInfoRow(
            icon: Icons.info_outline_rounded,
            title: 'Important',
            value: 'Please collect food within the agreed time.',
          ),
        ],
      ),
    );
  }
}

class _PickupInfoRow extends StatelessWidget {
  const _PickupInfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 38,
          width: 38,
          decoration: BoxDecoration(
            color: AppColors.iconBackgroundColor,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(
            icon,
            size: 19,
            color: AppColors.highlightColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: AppColors.secondaryTextColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
