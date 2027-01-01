
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';
import '../../../../../core/utils/responsive_helper.dart';

class SeekerWelcomeSection extends StatelessWidget {
  const SeekerWelcomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final fontSize = ResponsiveHelper.responsiveFontSize(
      context,
      mobile: 22,
      tablet: 25,
      desktop: 28,
    );

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, Seeker!',
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Find fresh food and share happiness.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.secondaryTextColor,
                ),
              ),
              const SizedBox(height: 12),
              const Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 17,
                    color: AppColors.secondaryColor,
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Your location',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColors.primaryColor,
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          height: 52,
          width: 52,
          decoration: BoxDecoration(
            color: AppColors.iconBackgroundColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.volunteer_activism_rounded,
            color: AppColors.primaryColor,
            size: 27,
          ),
        ),
      ],
    );
  }
}
