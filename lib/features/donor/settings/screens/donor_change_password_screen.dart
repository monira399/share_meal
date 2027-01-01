
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/custom_button.dart';

class DonorChangePasswordScreen extends StatefulWidget {
  const DonorChangePasswordScreen({super.key});

  static const String name = '/donor-change-password';

  @override
  State<DonorChangePasswordScreen> createState() =>
      _DonorChangePasswordScreenState();
}

class _DonorChangePasswordScreenState
    extends State<DonorChangePasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final current = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();

  bool hideCurrent = true;
  bool hidePassword = true;
  bool hideConfirm = true;

  @override
  void dispose() {
    current.dispose();
    password.dispose();
    confirm.dispose();
    super.dispose();
  }

  Widget _field(String label, TextEditingController controller,
      bool hidden, VoidCallback toggle, {bool isNew = false}) {
    return TextFormField(
      controller: controller,
      obscureText: hidden,
      validator: (value) {
        if (value == null || value.isEmpty) return 'Please enter $label';
        if (isNew && value.length < 8) return 'Minimum 8 characters required';
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: IconButton(
          onPressed: toggle,
          icon: Icon(hidden ? Icons.visibility_off : Icons.visibility),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _submit() {
    if (!formKey.currentState!.validate()) return;
    if (password.text != confirm.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Firebase integration pending')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(title: 'Change Password'),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _field('Current Password', current, hideCurrent,
                          () => setState(() => hideCurrent = !hideCurrent)),
                  const SizedBox(height: 18),
                  _field('New Password', password, hidePassword,
                          () => setState(() => hidePassword = !hidePassword),
                      isNew: true),
                  const SizedBox(height: 18),
                  _field('Confirm New Password', confirm, hideConfirm,
                          () => setState(() => hideConfirm = !hideConfirm),
                      isNew: true),
                  const SizedBox(height: 28),
                  CustomButton(
                    text: 'Update Password',
                    backgroundColor: AppColors.highlightColor,
                    foregroundColor: AppColors.primaryColor,
                    onPressed: _submit,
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
