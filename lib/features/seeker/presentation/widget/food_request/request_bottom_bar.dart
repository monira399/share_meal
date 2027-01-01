
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/shared/widgets/custom_button.dart';

class RequestBottomBar extends StatelessWidget {
  const RequestBottomBar({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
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
          text: 'Send Request',
          icon: Icons.send_rounded,
          backgroundColor: AppColors.highlightColor,
          foregroundColor: AppColors.primaryColor,
          onPressed: onPressed,
        ),
      ),
    );
  }
}
