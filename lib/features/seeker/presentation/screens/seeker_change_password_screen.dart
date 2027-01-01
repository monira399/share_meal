
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../donor/presentation/widgets/app_snack_bar.dart';
import '../widget/security/seeker_password_field.dart';
import '../widget/security/seeker_password_strength.dart';

class SeekerChangePasswordScreen extends StatefulWidget {
  const SeekerChangePasswordScreen({super.key});

  static const String name = '/seeker-change-password';

  @override
  State<SeekerChangePasswordScreen> createState() =>
      _SeekerChangePasswordScreenState();
}

class _SeekerChangePasswordScreenState
    extends State<SeekerChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _updatePassword() {
    if (!_formKey.currentState!.validate()) return;

    AppSnackBar.show(
      context,
      message: 'Password update will be enabled after Firebase integration.',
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
      appBar: const CustomAppBar(title: 'Change Password'),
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
                    Icons.shield_outlined,
                    size: 48,
                    color: AppColors.primaryColor,
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Secure Your Account',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'Create a strong password to keep your '
                        'ShareMeal account safe.',
                    style: TextStyle(
                      color: AppColors.secondaryTextColor,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 28),
                  SeekerPasswordField(
                    label: 'Current Password',
                    controller: _currentController,
                    validator: (value) =>
                    value == null || value.isEmpty
                        ? 'Enter your current password'
                        : null,
                  ),
                  const SizedBox(height: 20),
                  SeekerPasswordField(
                    label: 'New Password',
                    controller: _newController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter a new password';
                      }
                      if (value.length < 8) {
                        return 'Password must be at least 8 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  SeekerPasswordStrength(
                    controller: _newController,
                  ),
                  const SizedBox(height: 20),
                  SeekerPasswordField(
                    label: 'Confirm New Password',
                    controller: _confirmController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Confirm your new password';
                      }
                      if (value != _newController.text) {
                        return 'Passwords do not match';
                      }
                      if (value == _currentController.text) {
                        return 'Choose a different password';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 28),
                  CustomButton(
                    text: 'Update Password',
                    icon: Icons.lock_reset_rounded,
                    backgroundColor: AppColors.highlightColor,
                    foregroundColor: AppColors.primaryColor,
                    onPressed: _updatePassword,
                  ),
                  const SizedBox(height: 16),
                  const Center(
                    child: Text(
                      'Never share your password with anyone.',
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
