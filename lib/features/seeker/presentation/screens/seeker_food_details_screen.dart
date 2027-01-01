
import 'package:flutter/material.dart';
import 'package:share_meal/features/seeker/presentation/screens/seeker_food_request_screen.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../models/seeker_food_item.dart';
import '../widget/food_details/food_details_content.dart';
import '../widget/food_details/seeker_donor_info_card.dart';
import '../widget/food_details/seeker_pickup_info_card.dart';
import '../widget/food_details/seeker_food_details_bottom_bar.dart';

class SeekerFoodDetailsScreen extends StatelessWidget {
  static const String name = '/seeker-food-details';

  const SeekerFoodDetailsScreen({
    super.key,
    required this.food,
    this.onRequestFood,
  });

  final SeekerFoodItem food;
  final VoidCallback? onRequestFood;

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 16.0,
      tablet: 28.0,
      desktop: 36.0,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(title: 'Food Details'),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.all(padding),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: _buildContent(context),
          ),
        ),
      ),
      bottomNavigationBar: SeekerFoodDetailsBottomBar(
        onPressed: () {
          Navigator.pushNamed(
            context,
             SeekerFoodRequestScreen.name,
            arguments: food,
          );
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 850;

        if (isWide) {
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
                child: _buildSideInfo(),
              ),
            ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FoodDetailsContent(food: food),
            const SizedBox(height: 20),
            _buildSideInfo(),
          ],
        );
      },
    );
  }
  Widget _buildSideInfo() {
    return Column(
      children: [
        SeekerDonorInfoCard(donorName: food.donorName),
        const SizedBox(height: 20),
        const SeekerPickupInfoCard(),
      ],
    );
  }
}
