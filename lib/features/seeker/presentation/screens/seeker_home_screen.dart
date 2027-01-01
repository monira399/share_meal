
import 'package:flutter/material.dart';
import 'package:share_meal/features/seeker/presentation/screens/seeker_notifications_screen.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../donor/presentation/widgets/donor_bottom_nav_bar.dart';
import '../widget/home/seeker_category_section.dart';
import '../widget/home/seeker_food_card.dart';
import '../widget/home/seeker_food_section_header.dart';
import '../widget/home/seeker_search_bar.dart';
import '../widget/home/seeker_welcome_section.dart';


class SeekerHomeScreen extends StatelessWidget {
  const SeekerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(
        title: 'Find Food',
        showBackButton: false,
        actions: [
          IconButton(
            tooltip: 'Switch to Donor',
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                DonorBottomNavBar.name,
                    (route) => false,
              );
            },
            icon: const Icon(
              Icons.swap_horiz_rounded,
              size: 25,
            ),
          ),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {
              Navigator.pushNamed(
                context,
                SeekerNotificationsScreen.name,
              );
            },
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(
                  Icons.notifications_none_rounded,
                  size: 25,
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 9,
                    height: 9,
                    decoration: const BoxDecoration(
                      color: AppColors.highlightColor,
                      shape: BoxShape.circle,
                      border: Border.fromBorderSide(
                        BorderSide(
                          color: AppColors.primaryColor,
                          width: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SeekerWelcomeSection(),
                  const SizedBox(height: 24),

                  const SeekerSearchBar(),
                  const SizedBox(height: 28),

                  const SeekerCategorySection(),
                  const SizedBox(height: 30),

                  SeekerFoodSectionHeader(
                    title: 'Featured Food',
                    subtitle: 'Fresh food shared by our community',
                    onSeeAll: () {},
                  ),
                  const SizedBox(height: 16),

                  SizedBox(
                    height: 245,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        SeekerFoodCard(
                          title: 'Fresh Vegetables',
                          description: 'Freshly harvested vegetables',
                          quantity: '2 kg',
                          distance: '1.2 km away',
                          icon: Icons.eco_rounded,
                        ),
                        SizedBox(width: 14),
                        SeekerFoodCard(
                          title: 'Homemade Meals',
                          description: 'Delicious homemade food',
                          quantity: '3 packs',
                          distance: '2.5 km away',
                          icon: Icons.restaurant_rounded,
                        ),
                        SizedBox(width: 14),
                        SeekerFoodCard(
                          title: 'Fresh Fruits',
                          description: 'Seasonal fresh fruits',
                          quantity: '1.5 kg',
                          distance: '3 km away',
                          icon: Icons.apple_rounded,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  SeekerFoodSectionHeader(
                    title: 'Nearby Food',
                    subtitle: 'Available food around your location',
                    onSeeAll: () {},
                  ),
                  const SizedBox(height: 16),

                  const SeekerFoodCard(
                    title: 'Fresh Bakery Items',
                    description: 'Bread and bakery items',
                    quantity: '5 items',
                    distance: '0.8 km away',
                    icon: Icons.bakery_dining_rounded,
                    isHorizontal: true,
                  ),
                  const SizedBox(height: 14),
                  const SeekerFoodCard(
                    title: 'Rice & Curry',
                    description: 'Freshly prepared lunch',
                    quantity: '2 packs',
                    distance: '1.5 km away',
                    icon: Icons.rice_bowl_rounded,
                    isHorizontal: true,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
