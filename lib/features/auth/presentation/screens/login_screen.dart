import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_text_styles.dart';
import 'package:share_meal/core/constants/assets_path.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';
import 'package:share_meal/features/auth/presentation/screens/signup_screen.dart';
import 'package:share_meal/features/donor/presentation/widgets/donor_bottom_nav_bar.dart';

import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/custom_text_form_field.dart';
import '../widgets/sign_up_prompt.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const String name = '/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    // Responsive Values
    final logoSize = ResponsiveHelper.responsiveValue(
      context,
      mobile: 100,
      tablet: 115,
      desktop: 120,
    );
    final spacing = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 16,
      tablet: 20,
      desktop: 24,
    );
    final horizontalPadding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 20,
      tablet: 32,
      desktop: 40,
    );
    final headingSize = ResponsiveHelper.responsiveFontSize(
      context,
      mobile: 20,
      tablet: 23,
      desktop: 24,
    );
    final subHeadingSize = ResponsiveHelper.responsiveFontSize(
      context,
      mobile: 14,
      tablet: 15,
      desktop: 16,
    );

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: spacing,
                ),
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

                    SizedBox(height: spacing / 2),

                    // App Tagline
                    Center(
                      child: Text(
                        'Share Food, Share Happiness',
                        style: AppTextStyles.headingSmall.copyWith(
                          fontSize: subHeadingSize,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    SizedBox(height: spacing * 1.5),

                    // Welcome Heading
                    Center(
                      child: Text(
                        'Welcome Back!',
                        style: AppTextStyles.headingMedium.copyWith(
                          fontSize: headingSize,
                        ),
                      ),
                    ),

                    SizedBox(height: spacing / 3),

                    Center(
                      child: Text(
                        'Login in to continue sharing kindness',
                        style: TextStyle(fontSize: subHeadingSize),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    SizedBox(height: spacing * 1.5),

                    // Email
                    CustomTextField(
                      hintText: 'Enter your email',
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: Validators.email,
                    ),

                    SizedBox(height: spacing),

                    // Password
                    CustomTextField(
                      hintText: 'Enter your password',
                      prefixIcon: Icons.lock_outline,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                      validator: Validators.loginPassword,
                    ),

                    SizedBox(height: spacing / 2),

                    // Remember Me & Forgot Password
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Checkbox(
                              value: _rememberMe,
                              visualDensity: VisualDensity.compact,
                              onChanged: (value) {
                                setState(() {
                                  _rememberMe = value ?? false;
                                });
                              },
                            ),
                            const Text('Remember me'),
                          ],
                        ),

                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              ForgotPasswordScreen.name,
                            );
                          },
                          child: const Text('Forgot Password? '),
                        ),
                      ],
                    ),

                    SizedBox(height: spacing),

                    // Login Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, DonorBottomNavBar.name);
                        },
                        child: const Text('Login'),
                      ),
                    ),

                    SizedBox(height: spacing),

                    // Signup Prompt
                    SignupPrompt(
                      onTap: () {
                        Navigator.pushNamed(context, SignUpScreen.name);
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
