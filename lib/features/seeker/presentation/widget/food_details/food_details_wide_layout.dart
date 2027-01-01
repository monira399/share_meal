
import 'package:flutter/material.dart';

import '../../../models/seeker_food_item.dart';
import 'food_details_content.dart';
import 'seeker_donor_info_card.dart';
import 'seeker_pickup_info_card.dart';

class FoodDetailsWideLayout extends StatelessWidget {
  const FoodDetailsWideLayout({
    super.key,
    required this.food,
  });

  final SeekerFoodItem food;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 6,
          child: FoodDetailsContent(food: food),
        ),
        const SizedBox(width: 24),
        Expanded(
          flex: 4,
          child: Column(
            children: [
              SeekerDonorInfoCard(
                donorName: food.donorName,
              ),
              const SizedBox(height: 20),
              const SeekerPickupInfoCard(),
            ],
          ),
        ),
      ],
    );
  }
}
