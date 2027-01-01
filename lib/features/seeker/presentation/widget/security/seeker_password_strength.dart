
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';

class SeekerPasswordStrength extends StatelessWidget {
  const SeekerPasswordStrength({
    super.key,
    required this.controller,
  });

  final TextEditingController controller;

  int _getStrength(String password) {
    var score = 0;

    if (password.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(password)) score++;
    if (RegExp(r'[0-9]').hasMatch(password)) score++;
    if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      score++;
    }

    return score;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, child) {
        final password = value.text;
        final strength = _getStrength(password);

        final label = strength <= 1
            ? 'Weak'
            : strength == 2
            ? 'Fair'
            : strength == 3
            ? 'Good'
            : 'Strong';

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: List.generate(4, (index) {
                return Expanded(
                  child: Container(
                    height: 5,
                    margin: EdgeInsets.only(
                      right: index == 3 ? 0 : 5,
                    ),
                    decoration: BoxDecoration(
                      color: password.isEmpty ||
                          index >= strength
                          ? AppColors.borderColor
                          : AppColors.secondaryColor,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 7),
            Text(
              password.isEmpty
                  ? 'Use at least 8 characters'
                  : 'Password strength: $label',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.secondaryTextColor,
              ),
            ),
          ],
        );
      },
    );
  }
}
