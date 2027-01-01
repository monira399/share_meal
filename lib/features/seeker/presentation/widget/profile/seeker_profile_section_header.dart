
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';

class SeekerProfileSectionHeader extends StatelessWidget {
  const SeekerProfileSectionHeader({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 22,
        bottom: 10,
        left: 4,
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.primaryColor,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
