
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';

class SeekerRequestStatusChip extends StatelessWidget {
  const SeekerRequestStatusChip({
    super.key,
    required this.status,
    required this.isSelected,
    required this.onTap,
  });

  final String status;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isCancelled = status == 'Cancelled';

    return ChoiceChip(
      label: Text(status),
      selected: isSelected,
      onSelected: (_) => onTap(),
      showCheckmark: false,
      backgroundColor: AppColors.whiteColor,
      selectedColor: AppColors.selectedBackgroundColor,
      side: BorderSide(
        color: isSelected
            ? (isCancelled ? Colors.red : AppColors.primaryColor)
            : AppColors.borderColor,
      ),
      labelStyle: TextStyle(
        color: isSelected
            ? (isCancelled ? Colors.red : AppColors.primaryColor)
            : AppColors.secondaryTextColor,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
