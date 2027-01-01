
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/shared/widgets/custom_button.dart';

class RequestDetailsBottomBar extends StatelessWidget {
  const RequestDetailsBottomBar({
    super.key,
    required this.canCancel,
    required this.onCancel,
  });

  final bool canCancel;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    if (!canCancel) return const SizedBox.shrink();

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 12,
        ),
        decoration: const BoxDecoration(
          color: AppColors.whiteColor,
          border: Border(
            top: BorderSide(color: AppColors.borderColor),
          ),
        ),
        child: CustomButton(
          text: 'Cancel Request',
          icon: Icons.close_rounded,
          backgroundColor: AppColors.highlightColor,
          foregroundColor: AppColors.primaryColor,
          onPressed: onCancel,
        ),
      ),
    );
  }
}
