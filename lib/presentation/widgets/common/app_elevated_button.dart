import 'package:flutter/material.dart';
import '../../../core/themes/app_colors.dart';

class AppElevatedButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;
  final Size? minimumSize;
  final ButtonStyle? style;

  const AppElevatedButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 0,
    this.padding,
    this.borderRadius,
    this.minimumSize,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    final buttonStyle = style ?? ElevatedButton.styleFrom(
      backgroundColor: backgroundColor ?? AppColors.accent,
      foregroundColor: foregroundColor ?? Colors.white,
      elevation: elevation,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      minimumSize: minimumSize,
      shape: RoundedRectangleBorder(borderRadius: borderRadius ?? BorderRadius.circular(10)),
    );

    return icon != null
        ? ElevatedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon, size: 18),
            label: Text(
              label,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            style: buttonStyle,
          )
        : ElevatedButton(
            onPressed: onPressed,
            style: buttonStyle,
            child: Text(
              label,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          );
  }
}
