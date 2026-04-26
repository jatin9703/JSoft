import 'package:flutter/material.dart';
import '../../../core/themes/app_colors.dart';

class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final int? badge;
  final double size;
  final Color? color;
  final Color? badgeColor;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;

  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.badge,
    this.size = 22,
    this.color,
    this.badgeColor,
    this.padding = const EdgeInsets.all(8),
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: borderRadius,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: padding,
            child: Icon(icon, size: size, color: color ?? AppColors.textSecondary),
          ),
          if (badge != null)
            Positioned(
              top: 2,
              right: 2,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: badgeColor ?? const Color(0xFFEF4444),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '$badge',
                    style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
