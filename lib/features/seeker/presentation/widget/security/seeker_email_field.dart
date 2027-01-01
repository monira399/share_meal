
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';

class SeekerEmailField extends StatelessWidget {
  const SeekerEmailField({
    super.key,
    required this.label,
    required this.controller,
    this.validator,
    this.readOnly = false,
  });

  final String label;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          readOnly: readOnly,
          keyboardType: TextInputType.emailAddress,
          validator: validator,
          decoration: InputDecoration(
            hintText: 'Enter ${label.toLowerCase()}',
            filled: true,
            fillColor: readOnly
                ? AppColors.surfaceColor
                : AppColors.whiteColor,
            prefixIcon: const Icon(
              Icons.email_outlined,
              color: AppColors.secondaryColor,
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
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.primaryColor,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
