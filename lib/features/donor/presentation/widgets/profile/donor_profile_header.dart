
import 'dart:io';

import 'package:flutter/material.dart';
import '../../../../../app/theme/app_colors.dart';

class DonorProfileHeader extends StatelessWidget {
  const DonorProfileHeader({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
    required this.location,
    required this.profileImage,
    required this.onImageTap,
  });

  final String name;
  final String email;
  final String phone;
  final String location;
  final File? profileImage;
  final VoidCallback onImageTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(
                  color: AppColors.surfaceColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.secondaryColor,
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: profileImage != null
                      ? Image.file(
                    profileImage!,
                    fit: BoxFit.cover,
                  )
                      : const Icon(
                    Icons.person,
                    size: 52,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: InkWell(
                  onTap: onImageTap,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.whiteColor,
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.camera_alt_outlined,
                      color: AppColors.whiteColor,
                      size: 15,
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
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Food Donor',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.secondaryTextColor,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: AppColors.selectedBackgroundColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.verified_outlined,
                  size: 16,
                  color: AppColors.primaryColor,
                ),
                SizedBox(width: 6),
                Text(
                  'Active Donor',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Divider(color: AppColors.borderColor),
          const SizedBox(height: 10),
          _buildContactRow(
            Icons.email_outlined,
            'Email Address',
            email,
          ),
          const SizedBox(height: 14),
          _buildContactRow(
            Icons.phone_outlined,
            'Phone Number',
            phone,
          ),
          const SizedBox(height: 14),
          _buildContactRow(
            Icons.location_on_outlined,
            'Location',
            location,
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Row(
      children: [
        Container(
          height: 38,
          width: 38,
          decoration: BoxDecoration(
            color: AppColors.surfaceColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 19,
            color: AppColors.primaryColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.secondaryTextColor,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
