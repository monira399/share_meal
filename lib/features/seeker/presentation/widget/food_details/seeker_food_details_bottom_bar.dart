
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../../../../../shared/widgets/custom_button.dart';

class SeekerFoodDetailsBottomBar extends StatelessWidget {
  const SeekerFoodDetailsBottomBar({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 16.0,
      tablet: 28.0,
      desktop: 36.0,
    );

    return SafeArea(
      top: false,
      child: SizedBox(
        height: 76,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: padding, vertical: 8),
          decoration: const BoxDecoration(
            color: AppColors.whiteColor,
            border: Border(
              top: BorderSide(color: AppColors.borderColor),
            ),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: CustomButton(
                text: 'Request This Food',
                icon: Icons.volunteer_activism_rounded,
                backgroundColor: AppColors.highlightColor,
                foregroundColor: AppColors.primaryColor,
                onPressed: onPressed,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
