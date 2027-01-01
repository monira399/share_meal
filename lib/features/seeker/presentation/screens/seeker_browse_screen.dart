import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../models/seeker_food_item.dart';
import '../widget/home/seeker_browse_category_chip.dart';
import '../widget/home/seeker_browse_search_bar.dart';
import '../widget/seeker_browse_food_card.dart';


class SeekerBrowseScreen extends StatefulWidget {
  const SeekerBrowseScreen({super.key});

  @override
  State<SeekerBrowseScreen> createState() => _SeekerBrowseScreenState();
}

class _SeekerBrowseScreenState extends State<SeekerBrowseScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<String> _categories = const [
    'All',
    'Meals',
    'Rice',
    'Vegetables',
    'Fruits',
    'Bakery',
  ];

  final List<SeekerFoodItem> _foods = const [
    SeekerFoodItem(
      id: '1',
      name: 'Fresh Vegetable Meal',
      description: 'Healthy homemade vegetable meal.',
      category: 'Meals',
      quantity: '5 servings',
      distance: '1.2 km',
      donorName: 'Rahim Ahmed',
    ),
    SeekerFoodItem(
      id: '2',
      name: 'Fresh Cooked Rice',
      description: 'Freshly prepared rice for sharing.',
      category: 'Rice',
      quantity: '3 servings',
      distance: '2.0 km',
      donorName: 'Karim Hasan',
    ),
    SeekerFoodItem(
      id: '3',
      name: 'Fresh Vegetables',
      description: 'Fresh seasonal vegetables.',
      category: 'Vegetables',
      quantity: '2 kg',
      distance: '1.5 km',
      donorName: 'Fatema Akter',
    ),
    SeekerFoodItem(
      id: '4',
      name: 'Fresh Fruits Pack',
      description: 'A collection of fresh seasonal fruits.',
      category: 'Fruits',
      quantity: '3 packs',
      distance: '2.5 km',
      donorName: 'Nusrat Jahan',
    ),
    SeekerFoodItem(
      id: '5',
      name: 'Homemade Bread',
      description: 'Freshly baked homemade bread.',
      category: 'Bakery',
      quantity: '4 pieces',
      distance: '1.8 km',
      donorName: 'Sabbir Hossain',
    ),
    SeekerFoodItem(
      id: '6',
      name: 'Family Lunch Box',
      description: 'Fresh homemade lunch for sharing.',
      category: 'Meals',
      quantity: '4 servings',
      distance: '3.0 km',
      donorName: 'Ayesha Begum',
    ),
  ];

  List<SeekerFoodItem> get _filteredFoods {
    return _foods.where((food) {
      final matchesCategory = _selectedCategory == 'All' ||
          food.category == _selectedCategory;

      final query = _searchQuery.toLowerCase();

      final matchesSearch = food.name.toLowerCase().contains(query) ||
          food.description.toLowerCase().contains(query) ||
          food.category.toLowerCase().contains(query) ||
          food.donorName.toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
    });
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _clearFilters() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _selectedCategory = 'All';
    });
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 16,
      tablet: 28,
      desktop: 36,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(
        title: 'Browse Food',
        showBackButton: false,
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    20,
                    horizontalPadding,
                    12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Find Available Food',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Discover fresh food shared by people near you.',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.secondaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 18),
                      SeekerBrowseSearchBar(
                        controller: _searchController,
                        onChanged: _onSearchChanged,
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Categories',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 42,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _categories.length,
                          separatorBuilder: (_, _) =>
                          const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final category = _categories[index];

                            return SeekerBrowseCategoryChip(
                              category: category,
                              isSelected:
                              _selectedCategory == category,
                              onTap: () =>
                                  _onCategorySelected(category),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Available Food',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.highlightColor
                                  .withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${_filteredFoods.length} items found',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _filteredFoods.isEmpty
                      ? _buildEmptyState()
                      : _buildFoodGrid(horizontalPadding),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFoodGrid(double horizontalPadding) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final crossAxisCount = width >= 900
            ? 3
            : width >= 600
            ? 2
            : 1;

        return GridView.builder(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            4,
            horizontalPadding,
            20,
          ),
          itemCount: _filteredFoods.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: 240,
          ),
          itemBuilder: (context, index) {
            final food = _filteredFoods[index];

            return SeekerBrowseFoodCard(
              food: food,
              onTap: () {
                // Food details navigation will be connected later.
              },
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 76,
              width: 76,
              decoration: BoxDecoration(
                color: AppColors.surfaceColor,
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(
                Icons.search_off_rounded,
                size: 38,
                color: AppColors.highlightColor,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'No Food Found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Try another search or select a different category.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.secondaryTextColor,
              ),
            ),
            const SizedBox(height: 18),
            TextButton(
              onPressed: _clearFilters,
              child: const Text(
                'Clear Filters',
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}