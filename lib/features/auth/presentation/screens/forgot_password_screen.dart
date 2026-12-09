import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/custom_text_form_field.dart';
import 'login_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  static const String name = '/forgot_password';

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();

  final bool _isLoading = false;

  Future<void> _handleResetPassword() async {
    if (_formKey.currentState?.validate() != true) {
      return;
    }

    // Password reset functionality will be added later.
    // Firebase Auth: sendPasswordResetEmail()

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Password reset functionality coming soon!'),
      ),
    );
  }

  void _goToLogin() {
    Navigator.pushReplacementNamed(context, LoginScreen.name);
  }

  @override
  Widget build(BuildContext context) {
    final headingSize = ResponsiveHelper.responsiveFontSize(
      context,
      mobile: 24,
      tablet: 28,
      desktop: 30,
    );

    final descriptionSize = ResponsiveHelper.responsiveFontSize(
      context,
      mobile: 13,
      tablet: 14,
      desktop: 15,
    );

    final sectionSpacing = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 24,
      tablet: 28,
      desktop: 32,
    );

    final horizontalPadding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 20,
      tablet: 28,
      desktop: 32,
    );

    final iconSize = ResponsiveHelper.responsiveValue(
      context,
      mobile: 54,
      tablet: 64,
      desktop: 70,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(horizontalPadding),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Email Illustration
                    Center(
                      child: Container(
                        width: iconSize + 36,
                        height: iconSize + 36,
                        decoration: const BoxDecoration(
                          color: AppColors.surfaceColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.mark_email_unread_outlined,
                          size: iconSize,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),

                    SizedBox(height: sectionSpacing),

                    // Heading
                    Text(
                      'Forgot Password?',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headingSmall.copyWith(
                        fontSize: headingSize,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Description
                    Text(
                      "Don't worry! It happens. Please enter "
                      "the email address associated with your account.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: descriptionSize,
                        color: AppColors.secondaryTextColor,
                        height: 1.6,
                      ),
                    ),

                    SizedBox(height: sectionSpacing),

                    // Email Label
                    const Text(
                      'Email Address',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Email Field
                    CustomTextField(
                      controller: _emailController,
                      hintText: 'Enter your email',
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      validator: Validators.email,
                    ),

                    SizedBox(height: sectionSpacing),

                    // Reset Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleResetPassword,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          foregroundColor: AppColors.whiteColor,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.whiteColor,
                                ),
                              )
                            : const Text(
                                'Send Reset Link',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),

                    SizedBox(height: sectionSpacing),

                    // Back to Login
                    Center(
                      child: TextButton.icon(
                        onPressed: _goToLogin,
                        icon: const Icon(
                          Icons.arrow_back,
                          size: 18,
                          color: AppColors.primaryColor,
                        ),
                        label: const Text(
                          'Back to Login',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryColor,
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

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
}
