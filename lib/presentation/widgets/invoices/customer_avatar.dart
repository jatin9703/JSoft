

import 'package:flutter/material.dart';
import '../../../data/models/invoice.dart';
import '../../../core/themes/app_colors.dart';

const List<Color> _avatarColors = [
  Color(0xFF7C3AED),
  Color(0xFF2563EB),
  Color(0xFF059669),
  Color(0xFFDC2626),
  Color(0xFFD97706),
  Color(0xFF0891B2),
  Color(0xFF7C2D12),
  Color(0xFF1D4ED8),
];

class CustomerCell extends StatelessWidget {
  final Customer customer;

  const CustomerCell({super.key, required this.customer});

  Color _colorForName(String name) {
    final idx = name.codeUnitAt(0) % _avatarColors.length;
    return _avatarColors[idx];
  }

  @override
  Widget build(BuildContext context) {
    final color = _colorForName(customer.name);
    return Row(
      children: [
        CircleAvatar(
          radius: 17,
          backgroundColor: color.withOpacity(0.15),
          child: Text(
            customer.initials,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(customer.name, style: AppTextStyles.tableCell),
            Text(customer.email, style: AppTextStyles.tableCellMuted),
          ],
        ),
      ],
    );
  }
}