import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ServiceChip extends StatelessWidget {
  const ServiceChip({required this.icon, required this.label, super.key});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18, color: AppTheme.primary),
      label: Text(label),
      backgroundColor: Colors.white,
      side: const BorderSide(color: AppTheme.border),
    );
  }
}
