import 'package:flutter/material.dart';
import '../../../../../app/theme/app_colors.dart';

class DonorDonationSummary extends StatelessWidget {
  const DonorDonationSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        children: [
          Expanded(
            child: _SummaryItem(
              count: '12',
              label: 'Total Donations',
            ),
          ),
          Expanded(
            child: _SummaryItem(
              count: '8',
              label: 'Completed',
            ),
          ),
          Expanded(
            child: _SummaryItem(
              count: '4',
              label: 'Active',
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({
    required this.count,
    required this.label,
  });

  final String count;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.whiteColor,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.whiteColor,
          ),
        ),
      ],
    );
  }
}