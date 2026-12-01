import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool outlined;
  final Color? color;
  final IconData? icon;
  const CustomButton({super.key, required this.label, this.onPressed, this.outlined = false, this.color, this.icon});

  @override
  Widget build(BuildContext context) {
    final fg = outlined ? AppColors.text : Colors.white;
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: outlined ? AppColors.border : (color ?? AppColors.primary),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.w700, color: fg)),
          if (icon != null) ...[const SizedBox(width: 6), Icon(icon, size: 16, color: fg)],
        ]),
      ),
    );
  }
}
