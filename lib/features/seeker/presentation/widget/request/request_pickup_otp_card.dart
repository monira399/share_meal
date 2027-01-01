
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../app/theme/app_colors.dart';
import '../../../../donor/presentation/widgets/app_snack_bar.dart';

class RequestPickupOtpCard extends StatelessWidget {
  const RequestPickupOtpCard({super.key});

  static const String demoOtp = '123456';

  void _copyOtp(BuildContext context) {
    Clipboard.setData(
      const ClipboardData(text: demoOtp),
    );

    AppSnackBar.show(
      context,
      message: 'OTP copied successfully.',
      type: SnackBarType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.secondaryColor.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.verified_user_outlined,
                color: AppColors.primaryColor,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Pickup Verification OTP',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Share this OTP with the donor only after receiving your food.',
            style: TextStyle(fontSize: 13, height: 1.5),
          ),
          const SizedBox(height: 18),
          Center(
            child: Text(
              demoOtp,
              style: const TextStyle(
                fontSize: 30,
                letterSpacing: 10,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _copyOtp(context),
              icon: const Icon(Icons.copy_rounded),
              label: const Text('Copy OTP'),
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.highlightColor,
                foregroundColor: AppColors.primaryColor,
                side: BorderSide(
                  color: AppColors.primaryColor,
                    width: 1.2
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Keep this code private until pickup verification.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.secondaryTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
