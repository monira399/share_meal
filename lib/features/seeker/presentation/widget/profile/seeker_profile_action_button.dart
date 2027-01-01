
import 'package:flutter/material.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../shared/widgets/custom_button.dart';

class SeekerProfileActionButton extends StatelessWidget {
  const SeekerProfileActionButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      text: 'Edit Profile',
      icon: Icons.edit_outlined,
      backgroundColor: AppColors.highlightColor,
      foregroundColor: AppColors.primaryColor,
      onPressed: onPressed,
    );
  }
}
