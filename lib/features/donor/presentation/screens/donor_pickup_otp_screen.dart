
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/features/donor/presentation/widgets/app_snack_bar.dart';

import '../../../../shared/widgets/custom_app_bar.dart';
import '../../data/models/reservation_request_model.dart';

class DonorPickupOtpScreen extends StatefulWidget {
  const DonorPickupOtpScreen({
    super.key,
    required this.request,
  });

  final ReservationRequestModel request;

  static const String name = '/donor_pickup_otp';

  @override
  State<DonorPickupOtpScreen> createState() =>
      _DonorPickupOtpScreenState();
}

class _DonorPickupOtpScreenState
    extends State<DonorPickupOtpScreen> {
  final TextEditingController _otpController =
  TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isVerifying = false;

  // Demo OTP only. Replace with backend verification later.
  static const String _demoOtp = '123456';

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(
        title: 'PickUp Verification',
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),

                    _buildIllustration(),

                    const SizedBox(height: 25),

                    Text(
                      'Verify Food Pickup',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'Ask the food seeker for their pickup OTP '
                          'and enter it below to complete the donation.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.6,
                        color: Colors.grey.shade700,
                      ),
                    ),

                    const SizedBox(height: 28),

                    _buildRequestInformation(),

                    const SizedBox(height: 28),

                    _buildOtpInput(),

                    const SizedBox(height: 16),

                    _buildImportantNote(),

                    const SizedBox(height: 30),

                    _buildVerifyButton(),

                    const SizedBox(height: 14),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primaryColor,
                          side: BorderSide(
                            color: AppColors.borderColor,
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Go Back',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Illustration
  Widget _buildIllustration() {
    return Container(
      height: 115,
      width: 115,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.verified_user_outlined,
        size: 58,
        color: AppColors.highlightColor,
      ),
    );
  }

  // Request Information
  Widget _buildRequestInformation() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.borderColor.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Reservation Information',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),

          const SizedBox(height: 16),

          _buildInfoRow(
            icon: Icons.receipt_long_outlined,
            label: 'Request ID',
            value: widget.request.id,
          ),

          const SizedBox(height: 13),

          _buildInfoRow(
            icon: Icons.person_outline,
            label: 'Food Seeker',
            value: widget.request.seekerName,
          ),

          const SizedBox(height: 13),

          _buildInfoRow(
            icon: Icons.restaurant_outlined,
            label: 'Food',
            value: widget.request.foodName,
          ),

          const SizedBox(height: 13),

          _buildInfoRow(
            icon: Icons.restaurant_menu_outlined,
            label: 'Quantity',
            value: widget.request.quantity,
          ),
        ],
      ),
    );
  }

  // Information Row
  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 19,
          color: AppColors.secondaryColor,
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // OTP Input
  Widget _buildOtpInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Enter Pickup OTP',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryColor,
          ),
        ),

        const SizedBox(height: 10),

        TextFormField(
          controller: _otpController,
          keyboardType: TextInputType.number,
          maxLength: 6,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            letterSpacing: 10,
            color: AppColors.primaryColor,
          ),
          decoration: InputDecoration(
            hintText: '------',
            counterText: '',
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 18,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.borderColor,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.borderColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.primaryColor,
                width: 1.5,
              ),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter the pickup OTP.';
            }

            if (!RegExp(r'^\d{6}$').hasMatch(value)) {
              return 'OTP must contain exactly 6 digits.';
            }

            return null;
          },
        ),
      ],
    );
  }

  // Important Note
  Widget _buildImportantNote() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: AppColors.primaryColor,
            size: 21,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Only verify the OTP after the food has been '
                  'handed over to the seeker.',
              style: TextStyle(
                fontSize: 12,
                height: 1.5,
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Verify Button
  Widget _buildVerifyButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: _isVerifying ? null : _verifyOtp,
        icon: const Icon(Icons.verified_outlined),
        label: _isVerifying
            ? const Text('Verifying...')
            : const Text('Verify & Complete Pickup'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.highlightColor,
          foregroundColor: AppColors.primaryColor,
          disabledBackgroundColor:
          AppColors.highlightColor.withValues(alpha: 0.6),
          disabledForegroundColor: AppColors.primaryColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // OTP Verification
  void _verifyOtp() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (widget.request.status != 'Approved') {
      AppSnackBar.show(
        context,
        message: 'Only approved requests can be completed.',
        type: SnackBarType.error,
      );
      return;
    }

    setState(() {
      _isVerifying = true;
    });

    final enteredOtp = _otpController.text.trim();

    if (enteredOtp == _demoOtp) {
      AppSnackBar.show(
        context,
        message: 'Pickup verified successfully!',
        type: SnackBarType.success,
      );

      Navigator.pop(context, 'Completed');
    } else {
      setState(() {
        _isVerifying = false;
      });

      AppSnackBar.show(
        context,
        message: 'Invalid OTP. Please check and try again.',
        type: SnackBarType.error,
      );
    }
  }
}
