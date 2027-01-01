import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';

class SeekerProfileSupportButton extends StatelessWidget {
  const SeekerProfileSupportButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onPressed,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.borderColor),
      ),
      leading: const CircleAvatar(
        backgroundColor: AppColors.iconBackgroundColor,
        child: Icon(
          Icons.support_agent_rounded,
          color: AppColors.primaryColor,
        ),
      ),
      title: const Text(
        'Help & Support',
        style: TextStyle(
          color: AppColors.primaryColor,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: const Text('Get help and contact our team'),
      trailing: const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 16,
        color: AppColors.secondaryTextColor,
      ),
    );
  }
}