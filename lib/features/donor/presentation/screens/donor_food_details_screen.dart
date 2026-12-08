
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/responsive_content.dart';
import '../../../../shared/widgets/status_badge.dart';
import '../widgets/app_snack_bar.dart';
import 'donor_edit_donation_screen.dart';

class DonorFoodDetailsScreen extends StatelessWidget {
  const DonorFoodDetailsScreen({super.key});

  static const String name = '/donor_food_wwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwdetails';

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 16,
      tablet: 24,
      desktop: 28,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('Donation Details'),
        backgroundColor: AppColors.backgroundColor,
        foregroundColor: AppColors.primaryColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 700,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(horizontalPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFoodImage(),
                const SizedBox(height: 20),
                _buildFoodHeader(),
                const SizedBox(height: 22),
                _buildSectionTitle('Food Information'),
                const SizedBox(height: 12),
                _buildInfoCard([
                  _buildInfoRow(
                    Icons.restaurant_outlined,
                    'Food Category',
                    'Cooked Food',
                  ),
                  _buildInfoRow(
                    Icons.inventory_2_outlined,
                    'Quantity',
                    '5 Servings',
                  ),
                  _buildInfoRow(
                    Icons.calendar_today_outlined,
                    'Posted Date',
                    '07 December 2026',
                  ),
                ]),
                const SizedBox(height: 22),
                _buildSectionTitle('Pickup Information'),
                const SizedBox(height: 12),
                _buildInfoCard([
                  _buildInfoRow(
                    Icons.location_on_outlined,
                    'Pickup Location',
                    'Madhupur, Tangail',
                  ),
                  _buildInfoRow(
                    Icons.access_time_outlined,
                    'Pickup Time',
                    '10:00 AM - 2:00 PM',
                  ),
                ]),
                const SizedBox(height: 22),
                _buildSectionTitle('Description'),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: const Text(
                    'Freshly prepared homemade food. '
                        'Properly packed and ready for pickup. '
                        'Please collect within the given pickup time.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: AppColors.secondaryTextColor,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                _buildActionButtons(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFoodImage() {
    return Container(
      width: double.infinity,
      height: 210,
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.fastfood_outlined,
            size: 65,
            color: AppColors.primaryColor,
          ),
          SizedBox(height: 8),
          Text(
            'Food Image',
            style: TextStyle(
              color: AppColors.secondaryTextColor,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(
              child: Text(
                'Fresh Vegetable Rice',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
            StatusBadge(
              status: 'Active', label: 'active',
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'A fresh and healthy meal available for donation.',
          style: TextStyle(
            fontSize: 13,
            color: AppColors.secondaryTextColor,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: AppColors.primaryColor,
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        children: [
          for (int i = 0; i < children.length; i++) ...[
            children[i],
            if (i != children.length - 1)
              const Divider(
                height: 22,
                color: AppColors.borderColor,
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Row(
      children: [
        Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: AppColors.surfaceColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: AppColors.primaryColor,
            size: 20,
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
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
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

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: () async {
              final result = await Navigator.push<Map<String, dynamic>>(
                context,
                MaterialPageRoute(
                  builder: (context) => const DonorEditDonationScreen(),
                ),
              );

              if (!context.mounted || result == null) return;

              // Updated data is returned here.
              debugPrint('Updated Donation: $result');
            },
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Edit Donation'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.highlightColor,
              foregroundColor: AppColors.primaryColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton.icon(
            onPressed: () => _showCancelDialog(context),
            icon: const Icon(Icons.cancel_outlined),
            label: const Text('Cancel Donation'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }


  Future<void> _showCancelDialog(BuildContext context) async {
    const reasons = [
      'Food is no longer available',
      'Incorrect donation information',
      'Pickup arrangement issue',
      'Personal reason',
      'Other',
    ];

    String selectedReason = reasons.first;
    final otherReasonController = TextEditingController();
    String? validationMessage;

    final reason = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: AppColors.backgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              title: const Text(
                'Cancel Donation?',
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Please select a reason for cancelling this donation.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.secondaryTextColor,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 18),

                    DropdownButtonFormField<String>(
                      initialValue: selectedReason,
                      isExpanded: true,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.whiteColor,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 13,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.borderColor,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.borderColor,
                          ),
                        ),
                      ),
                      items: reasons.map((reason) {
                        return DropdownMenuItem(
                          value: reason,
                          child: Text(
                            reason,
                            style: const TextStyle(fontSize: 13),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value == null) return;

                        setDialogState(() {
                          selectedReason = value;
                          validationMessage = null;
                        });
                      },
                    ),

                    if (selectedReason == 'Other') ...[
                      const SizedBox(height: 14),
                      TextField(
                        controller: otherReasonController,
                        maxLines: 3,
                        maxLength: 150,
                        decoration: InputDecoration(
                          hintText: 'Write your reason...',
                          filled: true,
                          fillColor: AppColors.whiteColor,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: AppColors.borderColor,
                            ),
                          ),
                        ),
                      ),
                    ],

                    if (validationMessage != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        validationMessage!,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 12,
                        ),
                      ),
                    ],

                    const SizedBox(height: 12),
                    const Text(
                      'This action will cancel your donation. '
                          'Please make sure you have selected the correct reason.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryTextColor,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text(
                    'Keep Donation',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    String finalReason = selectedReason;

                    if (selectedReason == 'Other') {
                      finalReason = otherReasonController.text.trim();

                      if (finalReason.isEmpty) {
                        setDialogState(() {
                          validationMessage =
                          'Please write your cancellation reason.';
                        });
                        return;
                      }
                    }

                    Navigator.pop(dialogContext, finalReason);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.highlightColor,
                    foregroundColor: AppColors.primaryColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Confirm Cancellation',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );

    otherReasonController.dispose();

    if (!context.mounted || reason == null) return;

    // Demo only: actual donation status update will be connected later.
    AppSnackBar.show(
      context,
      message: 'Cancellation confirmed. Reason: $reason',
      type: SnackBarType.success,
    );
  }
}
