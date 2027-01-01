
import 'package:flutter/material.dart';


class SeekerProfileLogoutButton extends StatelessWidget {
  const SeekerProfileLogoutButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onPressed,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 3,
      ),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFFCE8E6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.logout_rounded,
          color: Colors.red,
          size: 21,
        ),
      ),
      title: const Text(
        'Logout',
        style: TextStyle(
          color: Colors.red,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 15,
        color: Colors.red,
      ),
    );
  }
}
