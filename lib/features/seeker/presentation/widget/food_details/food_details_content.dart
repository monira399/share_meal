
import 'package:flutter/material.dart';

import '../../../../../../app/theme/app_colors.dart';
import '../../../models/seeker_food_item.dart';
import '../common/seeker_food_details_hero.dart';
import 'seeker_food_info_card.dart';

class FoodDetailsContent extends StatelessWidget {
  const FoodDetailsContent({
    super.key,
    required this.food,
  });

  final SeekerFoodItem food;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SeekerFoodDetailsHero(
          foodName: food.name,
          category: food.category,
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                food.name,
                style: const TextStyle(
                  fontSize: 23,
                  height: 1.3,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
            const SizedBox(width: 8),
            _AvailabilityBadge(),
          ],
        ),
        const SizedBox(height: 18),
        SeekerFoodInfoCard(
          quantity: food.quantity,
          distance: food.distance,
          description: food.description,
        ),
      ],
    );
  }
}

class _AvailabilityBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: AppColors.selectedBackgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle_rounded,
            color: AppColors.secondaryColor,
            size: 14,
          ),
          SizedBox(width: 5),
          Text(
            'Available',
            style: TextStyle(
              color: AppColors.primaryColor,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
