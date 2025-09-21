import 'package:flutter/material.dart';

class PasswordRequirements extends StatelessWidget {
  final bool hasMinLength;
  final bool hasUppercase;
  final bool hasNumber;
  final bool hasSpecial;

  const PasswordRequirements({
    super.key,
    required this.hasMinLength,
    required this.hasUppercase,
    required this.hasNumber,
    required this.hasSpecial,
  });

  Widget _buildRequirement(String text, bool passed) {
    return Row(
      children: [
        Icon(Icons.circle, size: 10, color: passed ? Colors.green : Colors.grey),
        const SizedBox(width: 8),
        Text(text),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildRequirement("At least 8 characters", hasMinLength),
        _buildRequirement("Contains uppercase letter", hasUppercase),
        _buildRequirement("Contains number", hasNumber),
        _buildRequirement("Contains special character", hasSpecial),
      ],
    );
  }
}
