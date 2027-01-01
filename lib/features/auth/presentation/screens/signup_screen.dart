
import 'package:flutter/material.dart';

import 'package:share_meal/features/auth/presentation/screens/login_screen.dart';

import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/assets_path.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/custom_text_form_field.dart';
import '../../../donor/presentation/widgets/donor_bottom_nav_bar.dart';
import '../../../seeker/presentation/widget/seeker_bottom_nav_bar.dart';
import '../widgets/login_prompt.dart';
import '../widgets/role_selection.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name = '/sign_up';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _passwordController =
  TextEditingController();

  final TextEditingController _confirmPasswordController =
  TextEditingController();

  String? _selectedRole;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
  void _handleRoleChanged(String role) {
    final route = role == 'donor'
        ? DonorBottomNavBar.name
        : SeekerBottomNavBar.name;

    Navigator.pushNamedAndRemoveUntil(
      context,
      route,
          (route) => false,
    );
  }
  void _handleSignUp() {
    FocusScope.of(context).unfocus();

    if (_formKey.currentState?.validate() != true) {
      return;
    }

    if (_selectedRole == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select your role'),
        ),
      );
      return;
    }

    // Firebase Authentication and Firestore integration
    // will be implemented here.

    // Selected role: _selectedRole
  }

  @override
  Widget build(BuildContext context) {
    final logoSize = ResponsiveHelper.responsiveValue(
      context,
      mobile: 90,
      tablet: 110,
      desktop: 120,
    );

    final headingSize = ResponsiveHelper.responsiveFontSize(
      context,
      mobile: 18,
      tablet: 20,
      desktop: 22,
    );

    final sectionSpacing = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 20,
      tablet: 24,
      desktop: 28,
    );

    final horizontalPadding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 16,
      tablet: 24,
      desktop: 32,
    );

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(horizontalPadding),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Logo
                    Center(
                      child: Image.asset(
                        AssetsPath.logo,
                        height: logoSize,
                        width: logoSize,
                        fit: BoxFit.contain,
                      ),
                    ),

                    SizedBox(height: sectionSpacing / 2),

                    // Heading
                    Text(
                      'Share Food, Share Happiness',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headingSmall.copyWith(
                        fontSize: headingSize,
                      ),
                    ),

                    SizedBox(height: sectionSpacing),

                    // Role Selection
                    RoleSelection(
                      onRoleChanged: _handleRoleChanged,
                    ),

                    SizedBox(height: sectionSpacing),

                    // Full Name
                    CustomTextField(
                      hintText: 'Enter your Full Name',
                      prefixIcon: Icons.person_outline,
                      textInputAction: TextInputAction.next,
                      validator: Validators.name,
                    ),

                    SizedBox(height: sectionSpacing),

                    // Email
                    CustomTextField(
                      hintText: 'Enter your Email',
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: Validators.email,
                    ),

                    SizedBox(height: sectionSpacing),

                    // Phone
                    CustomTextField(
                      hintText: 'Enter your Phone Number',
                      prefixIcon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      validator: Validators.phoneNumber,
                    ),

                    SizedBox(height: sectionSpacing),

                    // Password
                    CustomTextField(
                      controller: _passwordController,
                      hintText: 'Enter your Password',
                      prefixIcon: Icons.lock_outline,
                      obscureText: true,
                      textInputAction: TextInputAction.next,
                      validator: Validators.signUpPassword,
                    ),

                    SizedBox(height: sectionSpacing),

                    // Confirm Password
                    CustomTextField(
                      controller: _confirmPasswordController,
                      hintText: 'Confirm your Password',
                      prefixIcon: Icons.lock_outline,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                      validator: (value) =>
                          Validators.confirmPassword(
                            value,
                            _passwordController.text,
                          ),
                    ),

                    SizedBox(height: sectionSpacing),

                    // Sign Up Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _handleSignUp,
                        child: const Text('Sign Up'),
                      ),
                    ),

                    SizedBox(height: sectionSpacing),

                    // Login Prompt
                    LoginPrompt(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          LoginScreen.name,
                        );
                      },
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
}
