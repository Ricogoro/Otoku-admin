import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final bool obscure;
  final IconData? prefix;
  final Widget? suffix;
  final int maxLines;
  const CustomTextField({super.key, required this.label, this.hint, this.controller, this.obscure = false,
      this.prefix, this.suffix, this.maxLines = 1});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.text)),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            obscureText: obscure,
            maxLines: maxLines,
            style: const TextStyle(fontSize: 14),
            decoration: InputDecoration(
                hintText: hint,
                prefixIcon: prefix == null ? null : Icon(prefix, size: 18, color: AppColors.muted),
                suffixIcon: suffix),
          ),
        ]),
      );
}
