import 'package:flutter/material.dart';

class AuthErrorText extends StatelessWidget {
  final String? error;

  const AuthErrorText({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    if (error == null) return const SizedBox.shrink();
    return Text(
      error!,
      style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
    );
  }
}
