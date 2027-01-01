
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';
import '../../../../../shared/widgets/custom_button.dart';

class SeekerLogoutDialog extends StatelessWidget {
  const SeekerLogoutDialog({
    super.key,
    required this.onConfirm,
  });

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      icon: const Icon(
        Icons.logout_rounded,
        color: Colors.red,
        size: 38,
      ),
      title: const Text(
        'Logout?',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColors.primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: const Text(
        'Are you sure you want to logout from your account?',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColors.secondaryTextColor,
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      actions: [
        Row(
          children: [
            Expanded(
              child: CustomButton(
                text: 'Cancel',
                backgroundColor: AppColors.surfaceColor,
                foregroundColor: AppColors.primaryColor,
                onPressed: () => Navigator.pop(context),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: CustomButton(
                text: 'Logout',
                backgroundColor: Colors.red,
                onPressed: onConfirm,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
