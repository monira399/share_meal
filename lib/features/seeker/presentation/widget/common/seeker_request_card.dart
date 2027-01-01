
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';
import '../../../../../shared/widgets/custom_button.dart';
import '../../../models/seeker_request_item.dart';

class SeekerRequestCard extends StatelessWidget {
  const SeekerRequestCard({
    super.key,
    required this.request,
    required this.onViewDetails,
  });

  final SeekerRequestItem request;
  final VoidCallback onViewDetails;

  Color get _statusColor {
    switch (request.status.toLowerCase()) {
      case 'approved':
        return AppColors.secondaryColor;
      case 'rejected':
        return Colors.red.shade400;
      case 'completed':
        return AppColors.primaryColor;
      default:
        return AppColors.highlightColor;
    }
  }

  Color get _statusBackground {
    switch (request.status.toLowerCase()) {
      case 'approved':
        return AppColors.selectedBackgroundColor;
      case 'rejected':
        return Colors.red.withValues(alpha: 0.08);
      case 'completed':
        return AppColors.surfaceColor;
      default:
        return AppColors.highlightColor.withValues(alpha: 0.20);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  color: AppColors.surfaceColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.restaurant_rounded,
                  color: AppColors.secondaryColor,
                  size: 27,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.foodName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Donor: ${request.donorName}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.secondaryTextColor,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _statusBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  request.status,
                  style: TextStyle(
                    color: _statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: AppColors.borderColor),
          const SizedBox(height: 12),
          _buildInfoRow(
            Icons.inventory_2_outlined,
            'Quantity',
            request.quantity,
          ),
          const SizedBox(height: 10),
          _buildInfoRow(
            Icons.calendar_today_outlined,
            'Requested',
            request.requestDate,
          ),
          const SizedBox(height: 10),
          _buildInfoRow(
            Icons.location_on_outlined,
            'Location',
            request.location,
          ),
          const SizedBox(height: 16),
          CustomButton(
            text: 'View Details',
            icon: Icons.arrow_forward_rounded,
            backgroundColor: AppColors.highlightColor,
            foregroundColor: AppColors.primaryColor,
            onPressed: onViewDetails,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
      IconData icon,
      String label,
      String value,
      ) {
    return Row(
      children: [
        Icon(
          icon,
          size: 17,
          color: AppColors.secondaryColor,
        ),
        const SizedBox(width: 9),
        Text(
          '$label:',
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.secondaryTextColor,
          ),
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
