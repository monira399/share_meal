import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';
import '../../models/seeker_food_item.dart';
import '../screens/seeker_food_details_screen.dart';

class SeekerBrowseFoodCard extends StatelessWidget {
  const SeekerBrowseFoodCard({
    super.key,
    required this.food,
    required this.onTap,
  });

  final SeekerFoodItem food;
  final VoidCallback onTap;

  IconData get _categoryIcon {
    switch (food.category.toLowerCase()) {
      case 'meals':
        return Icons.restaurant_rounded;
      case 'rice':
        return Icons.rice_bowl_rounded;
      case 'vegetables':
        return Icons.eco_rounded;
      case 'fruits':
        return Icons.apple_rounded;
      case 'bakery':
        return Icons.bakery_dining_rounded;
      default:
        return Icons.fastfood_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            SeekerFoodDetailsScreen.name,
            arguments: food,
          );
        },
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 54,
                    width: 54,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceColor,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      _categoryIcon,
                      size: 28,
                      color: AppColors.secondaryColor,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.highlightColor.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Available',
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                food.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.primaryColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                food.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.secondaryTextColor,
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              const Divider(color: AppColors.borderColor),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.restaurant_menu_rounded,
                    size: 16,
                    color: AppColors.highlightColor,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      food.quantity,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryTextColor,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: AppColors.secondaryColor,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    food.distance,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.secondaryTextColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const CircleAvatar(
                    radius: 12,
                    backgroundColor: AppColors.iconBackgroundColor,
                    child: Icon(
                      Icons.person,
                      size: 15,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      food.donorName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.secondaryTextColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    size: 18,
                    color: AppColors.primaryColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}