
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../../../models/seeker_request_confirmation.dart';

class SeekerRequestSuccessContent extends StatelessWidget {
  const SeekerRequestSuccessContent({
    super.key,
    required this.confirmation,
  });

  final SeekerRequestConfirmation confirmation;

  @override
  Widget build(BuildContext context) {
    final iconSize = ResponsiveHelper.responsiveValue(
      context,
      mobile: 76.0,
      tablet: 88.0,
      desktop: 96.0,
    );

    return Column(
      children: [
        Container(
          width: iconSize,
          height: iconSize,
          decoration: const BoxDecoration(
            color: AppColors.iconBackgroundColor,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.check_circle_rounded,
            color: AppColors.primaryColor,
            size: 54,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Request Submitted!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryColor,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Your food request has been submitted successfully. '
              'Please wait for the donor to respond.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.secondaryTextColor,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 28),
        _buildDetails(),
      ],
    );
  }

  Widget _buildDetails() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        children: [
          _detailRow('Request ID', confirmation.requestId),
          _detailRow('Food', confirmation.foodName),
          _detailRow('Quantity', confirmation.quantity),
          _detailRow('Donor', confirmation.donorName),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Status',
                style: TextStyle(color: AppColors.secondaryTextColor),
              ),
              Text(
                confirmation.status,
                style: const TextStyle(
                  color: AppColors.highlightColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: AppColors.secondaryTextColor),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

