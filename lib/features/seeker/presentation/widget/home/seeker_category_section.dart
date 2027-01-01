
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';

class SeekerCategorySection extends StatelessWidget {
  const SeekerCategorySection({super.key});

  static const List<_FoodCategory> _categories = [
    _FoodCategory('All', Icons.grid_view_rounded),
    _FoodCategory('Meals', Icons.restaurant_rounded),
    _FoodCategory('Fruits', Icons.apple_rounded),
    _FoodCategory('Vegetables', Icons.eco_rounded),
    _FoodCategory('Bakery', Icons.bakery_dining_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Categories',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryColor,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 95,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 20),
            itemBuilder: (context, index) {
              final category = _categories[index];

              return _CategoryItem(
                title: category.title,
                icon: category.icon,
                isSelected: index == 0,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FoodCategory {
  const _FoodCategory(this.title, this.icon);

  final String title;
  final IconData icon;
}

class _CategoryItem extends StatelessWidget {
  const _CategoryItem({
    required this.title,
    required this.icon,
    required this.isSelected,
  });

  final String title;
  final IconData icon;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 65,
      child: Column(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.iconBackgroundColor,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Icon(
              icon,
              color: isSelected
                  ? AppColors.whiteColor
                  : AppColors.primaryColor,
              size: 25,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            maxLines: 1,
            style: TextStyle(
              fontSize: 11,
              fontWeight:
              isSelected ? FontWeight.bold : FontWeight.w500,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
