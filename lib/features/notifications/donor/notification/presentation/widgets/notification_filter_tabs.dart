
import 'package:flutter/material.dart';

import '../../../../../../app/theme/app_colors.dart';
import '../../../../../../core/utils/responsive_helper.dart';


class NotificationFilterTabs extends StatelessWidget {
  const NotificationFilterTabs({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  final String selectedFilter;
  final ValueChanged<String> onFilterChanged;

  static const List<String> filters = ['All', 'Unread'];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((filter) {
          final isSelected = selectedFilter == filter;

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
                  color: isSelected
                      ? AppColors.primaryColor
                      : AppColors.secondaryTextColor,
                ),
              ),
              selected: isSelected,
              showCheckmark: false,
              onSelected: (_) => onFilterChanged(filter),
              selectedColor: AppColors.highlightColor,
              backgroundColor: AppColors.whiteColor,
              side: BorderSide(
                color: isSelected
                    ? AppColors.primaryColor
                    : AppColors.borderColor,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.responsiveSpacing(
                  context,
                  mobile: 10,
                  tablet: 12,
                  desktop: 14,
                ),
                vertical: 7,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
