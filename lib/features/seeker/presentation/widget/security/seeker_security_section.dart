
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';

class SeekerSecuritySection extends StatelessWidget {
  const SeekerSecuritySection({
    super.key,
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12, top: 20),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
        ),
        child,
      ],
    );
  }
}
