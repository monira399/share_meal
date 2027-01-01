import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';

class SeekerBrowseCategoryChip extends StatelessWidget {
  const SeekerBrowseCategoryChip({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  final String category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(category),
      selected: isSelected,
      onSelected: (_) => onTap(),
      showCheckmark: false,
      backgroundColor: AppColors.highlightColor,
      selectedColor: AppColors.selectedBackgroundColor,
      side: BorderSide(
        color: isSelected
            ? AppColors.primaryColor
            : AppColors.borderColor,
      ),
      labelStyle: TextStyle(
        color: isSelected
            ? AppColors.primaryColor
            : AppColors.secondaryTextColor,
        fontSize: 13,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}