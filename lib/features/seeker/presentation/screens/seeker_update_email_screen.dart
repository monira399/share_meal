
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../donor/presentation/widgets/app_snack_bar.dart';
import '../widget/security/seeker_email_field.dart';

class SeekerUpdateEmailScreen extends StatefulWidget {
  const SeekerUpdateEmailScreen({super.key});

  static const String name = '/seeker-update-email';

  @override
  State<SeekerUpdateEmailScreen> createState() =>
      _SeekerUpdateEmailScreenState();
}

class _SeekerUpdateEmailScreenState
    extends State<SeekerUpdateEmailScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentEmailController = TextEditingController();
  final _newEmailController = TextEditingController();
  final _confirmEmailController = TextEditingController();

  @override
  void dispose() {
    _currentEmailController.dispose();
    _newEmailController.dispose();
    _confirmEmailController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }

    final emailRegex = RegExp(
      r'^[\w.+-]+@[\w-]+\.[\w.-]+$',
    );

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }

    return null;
  }

  void _updateEmail() {
    if (!_formKey.currentState!.validate()) return;

    if (_newEmailController.text.trim().toLowerCase() ==
        _currentEmailController.text.trim().toLowerCase()) {
      AppSnackBar.show(
        context,
        message: 'New email must be different from current email.',
        type: SnackBarType.warning,
      );
      return;
    }

    AppSnackBar.show(
      context,
      message: 'Email update will be enabled after Firebase integration.',
      type: SnackBarType.info,
    );
  }

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 16.0,
      tablet: 28.0,
      desktop: 36.0,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(title: 'Update Email'),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 550),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(padding),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.mark_email_read_outlined,
                    size: 48,
                    color: AppColors.primaryColor,
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Update Your Email',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'Keep your email address up to date '
                        'to receive important ShareMeal notifications.',
                    style: TextStyle(
                      color: AppColors.secondaryTextColor,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 28),
                  SeekerEmailField(
                    label: 'Current Email',
                    controller: _currentEmailController,
                    validator: _validateEmail,
                  ),
                  const SizedBox(height: 20),
                  SeekerEmailField(
                    label: 'New Email',
                    controller: _newEmailController,
                    validator: _validateEmail,
                  ),
                  const SizedBox(height: 20),
                  SeekerEmailField(
                    label: 'Confirm New Email',
                    controller: _confirmEmailController,
                    validator: (value) {
                      final error = _validateEmail(value);
                      if (error != null) return error;

                      if (value!.trim().toLowerCase() !=
                          _newEmailController.text
                              .trim()
                              .toLowerCase()) {
                        return 'Email addresses do not match';
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 28),
                  CustomButton(
                    text: 'Update Email',
                    icon: Icons.email_outlined,
                    backgroundColor: AppColors.highlightColor,
                    foregroundColor: AppColors.primaryColor,
                    onPressed: _updateEmail,
                  ),
                  const SizedBox(height: 16),
                  const Center(
                    child: Text(
                      'Your email is used for account communication.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.secondaryTextColor,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
