
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';

class SeekerAddressEmptyState extends StatelessWidget {
  const SeekerAddressEmptyState({
    super.key,
    required this.onAddAddress,
  });

  final VoidCallback onAddAddress;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.location_off_outlined,
              size: 65,
              color: AppColors.secondaryColor,
            ),
            const SizedBox(height: 16),
            const Text(
              'No Saved Addresses',
              style: TextStyle(
                color: AppColors.primaryColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add an address to make your food pickup easier.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.secondaryTextColor,
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton(
              onPressed: onAddAddress,
              child: const Text('Add Address'),
            ),
          ],
        ),
      ),
    );
  }
}
