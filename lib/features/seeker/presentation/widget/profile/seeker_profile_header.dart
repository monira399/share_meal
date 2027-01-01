
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';

class SeekerProfileHeader extends StatelessWidget {
  const SeekerProfileHeader({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
    required this.location,
    required this.onEdit,
  });

  final String name;
  final String email;
  final String phone;
  final String location;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              const CircleAvatar(
                radius: 43,
                backgroundColor: AppColors.surfaceColor,
                child: Icon(
                  Icons.person_rounded,
                  size: 48,
                  color: AppColors.primaryColor,
                ),
              ),
              Positioned(
                right: -2,
                bottom: 0,
                child: GestureDetector(
                  onTap: onEdit,
                  child: Container(
                    padding: const EdgeInsets.all(7),
                    decoration: const BoxDecoration(
                      color: AppColors.highlightColor,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.edit_rounded,
                      size: 16,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.whiteColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'ShareMeal Member',
            style: TextStyle(
              color: AppColors.surfaceColor,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 22),
          const Divider(color: AppColors.surfaceColor),
          const SizedBox(height: 12),
          _ProfileInfo(
            icon: Icons.email_outlined,
            value: email,
          ),
          _ProfileInfo(
            icon: Icons.phone_outlined,
            value: phone,
          ),
          _ProfileInfo(
            icon: Icons.location_on_outlined,
            value: location,
          ),
        ],
      ),
    );
  }
}

class _ProfileInfo extends StatelessWidget {
  const _ProfileInfo({
    required this.icon,
    required this.value,
  });

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.highlightColor,
            size: 19,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.whiteColor,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
