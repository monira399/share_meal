import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/responsive_content.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../../shared/widgets/status_badge.dart';
import 'donor_food_details_screen.dart';

class DonorPostsScreen extends StatefulWidget {
  const DonorPostsScreen({super.key});

  static const String name = '/donor_posts';

  @override
  State<DonorPostsScreen> createState() => _DonorPostsScreenState();
}

class _DonorPostsScreenState extends State<DonorPostsScreen> {
  String _selectedFilter = 'All';

  final List<Map<String, dynamic>> _donations = [
    {
      'title': 'Fresh Vegetable Rice',
      'quantity': '5 portions',
      'location': 'Madhupur, Tangail',
      'date': 'Today, 10:30 AM',
      'status': 'Active',
      'icon': Icons.rice_bowl_outlined,
    },
    {
      'title': 'Homemade Chicken Curry',
      'quantity': '3 portions',
      'location': 'Madhupur, Tangail',
      'date': 'Yesterday, 04:00 PM',
      'status': 'Pending',
      'icon': Icons.restaurant_outlined,
    },
    {
      'title': 'Fresh Fruits',
      'quantity': '4 portions',
      'location': 'Madhupur, Tangail',
      'date': 'Dec 04, 2026',
      'status': 'Completed',
      'icon': Icons.apple_outlined,
    },
  ];

  final List<String> _filters = ['All', 'Active', 'Pending', 'Completed'];

  List<Map<String, dynamic>> get _filteredDonations {
    if (_selectedFilter == 'All') {
      return _donations;
    }

    return _donations
        .where((donation) => donation['status'] == _selectedFilter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 16,
      tablet: 24,
      desktop: 28,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(title: const Text('My Posts'), centerTitle: false),
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 750,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  ResponsiveHelper.responsiveSpacing(
                    context,
                    mobile: 16,
                    tablet: 20,
                    desktop: 24,
                  ),
                  horizontalPadding,
                  12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: 'Your Food Donations'),
                    SizedBox(
                      height: ResponsiveHelper.responsiveSpacing(
                        context,
                        mobile: 6,
                        tablet: 8,
                        desktop: 10,
                      ),
                    ),
                    Text(
                      'Manage and track all your food donations.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.secondaryTextColor,
                        fontSize: ResponsiveHelper.responsiveFontSize(
                          context,
                          mobile: 13,
                          tablet: 14,
                          desktop: 15,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: ResponsiveHelper.responsiveSpacing(
                        context,
                        mobile: 16,
                        tablet: 20,
                        desktop: 24,
                      ),
                    ),
                    _buildFilterTabs(),
                  ],
                ),
              ),
              Expanded(
                child: _filteredDonations.isEmpty
                    ? _buildEmptyState()
                    : ListView.separated(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          4,
                          horizontalPadding,
                          24,
                        ),
                        itemCount: _filteredDonations.length,
                        separatorBuilder: (_, __) => SizedBox(
                          height: ResponsiveHelper.responsiveSpacing(
                            context,
                            mobile: 12,
                            tablet: 16,
                            desktop: 18,
                          ),
                        ),
                        itemBuilder: (context, index) {
                          return _buildDonationCard(_filteredDonations[index]);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _filters.map((filter) {
          final isSelected = _selectedFilter == filter;

          return Padding(
            padding: EdgeInsets.only(
              right: ResponsiveHelper.responsiveSpacing(
                context,
                mobile: 8,
                tablet: 10,
                desktop: 12,
              ),
            ),
            child: ChoiceChip(
              label: Text(
                filter,
                style: TextStyle(
                  fontSize: ResponsiveHelper.responsiveFontSize(
                    context,
                    mobile: 12,
                    tablet: 13,
                    desktop: 14,
                  ),
                  fontWeight: FontWeight.w600,
                ),
              ),
              selected: isSelected,
              showCheckmark: false,
              onSelected: (_) {
                setState(() {
                  _selectedFilter = filter;
                });
              },
              selectedColor: AppColors.primaryColor,
              backgroundColor: AppColors.whiteColor,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppColors.secondaryTextColor,
              ),
              side: BorderSide(
                color: isSelected
                    ? AppColors.primaryColor
                    : AppColors.borderColor,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.responsiveSpacing(
                  context,
                  mobile: 10,
                  tablet: 12,
                  desktop: 14,
                ),
                vertical: 8,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDonationCard(Map<String, dynamic> donation) {
    final status = donation['status'] as String;

    return Container(
      padding: ResponsiveHelper.responsivePadding(
        context,
        mobile: 12,
        tablet: 16,
        desktop: 18,
      ),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(
          ResponsiveHelper.responsiveSpacing(
            context,
            mobile: 14,
            tablet: 16,
            desktop: 18,
          ),
        ),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: ResponsiveHelper.responsiveValue(
                  context,
                  mobile: 60,
                  tablet: 68,
                  desktop: 72,
                ),
                width: ResponsiveHelper.responsiveValue(
                  context,
                  mobile: 60,
                  tablet: 68,
                  desktop: 72,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  donation['icon'] as IconData,
                  size: ResponsiveHelper.responsiveFontSize(
                    context,
                    mobile: 28,
                    tablet: 30,
                    desktop: 32,
                  ),
                  color: AppColors.primaryColor,
                ),
              ),
              SizedBox(
                width: ResponsiveHelper.responsiveSpacing(
                  context,
                  mobile: 10,
                  tablet: 12,
                  desktop: 14,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      donation['title'] as String,
                      style: TextStyle(
                        fontSize: ResponsiveHelper.responsiveFontSize(
                          context,
                          mobile: 14,
                          tablet: 15,
                          desktop: 16,
                        ),
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    SizedBox(
                      height: ResponsiveHelper.responsiveSpacing(
                        context,
                        mobile: 5,
                        tablet: 6,
                        desktop: 8,
                      ),
                    ),
                    Text(
                      donation['quantity'] as String,
                      style: TextStyle(
                        fontSize: ResponsiveHelper.responsiveFontSize(
                          context,
                          mobile: 12,
                          tablet: 13,
                          desktop: 14,
                        ),
                        color: AppColors.secondaryTextColor,
                      ),
                    ),
                    SizedBox(
                      height: ResponsiveHelper.responsiveSpacing(
                        context,
                        mobile: 7,
                        tablet: 8,
                        desktop: 10,
                      ),
                    ),
                    StatusBadge(
                      label: status,
                      status: status.toLowerCase(),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            height: ResponsiveHelper.responsiveSpacing(
              context,
              mobile: 12,
              tablet: 14,
              desktop: 16,
            ),
          ),
          const Divider(height: 1, color: AppColors.borderColor),
          SizedBox(
            height: ResponsiveHelper.responsiveSpacing(
              context,
              mobile: 10,
              tablet: 12,
              desktop: 14,
            ),
          ),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 17,
                color: AppColors.secondaryColor,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  donation['location'] as String,
                  style: TextStyle(
                    fontSize: ResponsiveHelper.responsiveFontSize(
                      context,
                      mobile: 11,
                      tablet: 12,
                      desktop: 13,
                    ),
                    color: AppColors.secondaryTextColor,
                  ),
                ),
              ),
              const Icon(
                Icons.access_time,
                size: 15,
                color: AppColors.secondaryColor,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  donation['date'] as String,
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    fontSize: ResponsiveHelper.responsiveFontSize(
                      context,
                      mobile: 10,
                      tablet: 11,
                      desktop: 12,
                    ),
                    color: AppColors.secondaryTextColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: ResponsiveHelper.responsiveSpacing(
              context,
              mobile: 12,
              tablet: 14,
              desktop: 16,
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  DonorFoodDetailsScreen.name,
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryColor,
                backgroundColor: AppColors.highlightColor,
                side: const BorderSide(color: AppColors.primaryColor),
                padding: EdgeInsets.symmetric(
                  vertical: ResponsiveHelper.responsiveSpacing(
                    context,
                    mobile: 10,
                    tablet: 12,
                    desktop: 14,
                  ),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                'View Details',
                style: TextStyle(
                  fontSize: ResponsiveHelper.responsiveFontSize(
                    context,
                    mobile: 13,
                    tablet: 14,
                    desktop: 15,
                  ),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: ResponsiveHelper.responsivePadding(
          context,
          mobile: 20,
          tablet: 28,
          desktop: 32,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: ResponsiveHelper.responsiveFontSize(
                context,
                mobile: 55,
                tablet: 65,
                desktop: 72,
              ),
              color: AppColors.secondaryColor.withValues(alpha: 0.7),
            ),
            SizedBox(
              height: ResponsiveHelper.responsiveSpacing(
                context,
                mobile: 12,
                tablet: 16,
                desktop: 20,
              ),
            ),
            Text(
              'No Donations Found',
              style: TextStyle(
                fontSize: ResponsiveHelper.responsiveFontSize(
                  context,
                  mobile: 16,
                  tablet: 17,
                  desktop: 19,
                ),
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            SizedBox(
              height: ResponsiveHelper.responsiveSpacing(
                context,
                mobile: 6,
                tablet: 8,
                desktop: 10,
              ),
            ),
            Text(
              'You have no donations in this category.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: ResponsiveHelper.responsiveFontSize(
                  context,
                  mobile: 12,
                  tablet: 13,
                  desktop: 14,
                ),
                color: AppColors.secondaryTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
