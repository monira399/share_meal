
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';

class SeekerFoodCard extends StatelessWidget {
  const SeekerFoodCard({
    super.key,
    required this.title,
    required this.description,
    required this.quantity,
    required this.distance,
    required this.icon,
    this.isHorizontal = false,
  });

  final String title;
  final String description;
  final String quantity;
  final String distance;
  final IconData icon;
  final bool isHorizontal;

  @override
  Widget build(BuildContext context) {
    final image = Container(
      height: isHorizontal ? 105 : 105,
      width: isHorizontal ? 105 : double.infinity,
      decoration: BoxDecoration(
        color: AppColors.iconBackgroundColor,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Icon(
        icon,
        size: 42,
        color: AppColors.primaryColor,
      ),
    );

    final details = Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            description,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.secondaryTextColor,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.inventory_2_outlined,
                size: 14,
                color: AppColors.secondaryColor,
              ),
              const SizedBox(width: 4),
              Text(
                quantity,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.secondaryTextColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 14,
                color: AppColors.secondaryColor,
              ),
              const SizedBox(width: 4),
              Text(
                distance,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.secondaryTextColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );

    return Container(
      width: isHorizontal ? double.infinity : 225,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: AppColors.borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: isHorizontal
          ? Row(
        children: [
          image,
          const SizedBox(width: 14),
          details,
          const SizedBox(width: 8),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 15,
            color: AppColors.secondaryTextColor,
          ),
        ],
      )
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          image,
          const SizedBox(height: 12),
          details,
        ],
      ),
    );
  }
}
