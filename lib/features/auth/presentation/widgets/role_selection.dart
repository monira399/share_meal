
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/constants/assets_path.dart';
import '../../../../core/utils/responsive_helper.dart';

class RoleSelection extends StatefulWidget {
  final ValueChanged<String>? onRoleChanged;

  const RoleSelection({
    super.key,
    this.onRoleChanged,
  });

  @override
  State<RoleSelection> createState() => _RoleSelectionState();
}

class _RoleSelectionState extends State<RoleSelection> {
  String? _selectedRole;

  void _handleRoleChanged(String role) {
    setState(() {
      _selectedRole = role;
    });

    widget.onRoleChanged?.call(role);
  }

  @override
  Widget build(BuildContext context) {
    final headingSize = ResponsiveHelper.responsiveFontSize(
      context,
      mobile: 18,
      tablet: 20,
      desktop: 22,
    );

    final sectionSpacing = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 16,
      tablet: 20,
      desktop: 24,
    );

    final cardSpacing = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 12,
      tablet: 16,
      desktop: 18,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose Your Role',
          style: TextStyle(
            fontSize: headingSize,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColor,
          ),
        ),

        SizedBox(height: sectionSpacing),

        _buildRoleCard(
          role: 'donor',
          title: 'Food Donor',
          description: 'Share extra food with people who need it.',
          iconPath: AssetsPath.donorIcon,
        ),

        SizedBox(height: cardSpacing),

        _buildRoleCard(
          role: 'seeker',
          title: 'Food Seeker',
          description: 'Find and request available food nearby.',
          iconPath: AssetsPath.seekerIcon,
        ),
      ],
    );
  }

  Widget _buildRoleCard({
    required String role,
    required String title,
    required String description,
    required String iconPath,
  }) {
    final isSelected = _selectedRole == role;

    final cardPadding = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 14,
      tablet: 18,
      desktop: 20,
    );

    final iconSize = ResponsiveHelper.responsiveValue(
      context,
      mobile: 44,
      tablet: 50,
      desktop: 54,
    );

    final titleSize = ResponsiveHelper.responsiveFontSize(
      context,
      mobile: 15,
      tablet: 16,
      desktop: 17,
    );

    final descriptionSize = ResponsiveHelper.responsiveFontSize(
      context,
      mobile: 12,
      tablet: 13,
      desktop: 14,
    );

    final contentSpacing = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 12,
      tablet: 14,
      desktop: 16,
    );

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => _handleRoleChanged(role),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(cardPadding),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.selectedBackgroundColor
              : AppColors.whiteColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryColor
                : AppColors.borderColor,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: iconSize,
              height: iconSize,
              decoration: BoxDecoration(
                color: AppColors.iconBackgroundColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: SvgPicture.asset(
                  iconPath,
                  width: iconSize * 0.65,
                  height: iconSize * 0.65,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            SizedBox(width: contentSpacing),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: titleSize,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    description,
                    style: TextStyle(
                      fontSize: descriptionSize,
                      color: AppColors.secondaryTextColor,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(width: contentSpacing / 2),

            Icon(
              isSelected
                  ? Icons.check_circle
                  : Icons.circle_outlined,
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.greyColor,
              size: ResponsiveHelper.responsiveValue(
                context,
                mobile: 22,
                tablet: 24,
                desktop: 26,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
