
import 'package:flutter/material.dart';
import '../../../../../app/theme/app_colors.dart';

class SeekerProfileInfoTile extends StatelessWidget {
  const SeekerProfileInfoTile({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.whiteColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.borderColor),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.secondaryColor),
        title: Text(title, style: const TextStyle(
          color: AppColors.secondaryTextColor, fontSize: 12,
        )),
        subtitle: Text(value, style: const TextStyle(
          color: AppColors.primaryColor,
          fontWeight: FontWeight.w600,
        )),
      ),
    );
  }
}
