import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFFE8812A);
  static const primaryDark = Color(0xFFB4590C);
  static const primarySoft = Color(0xFFFDEFE0);
  static const bg = Color(0xFFF7F6F4);
  static const surface = Colors.white;
  static const border = Color(0xFFEAE6E1);
  static const text = Color(0xFF2B2420);
  static const muted = Color(0xFF8A817A);
  static const blue = Color(0xFF3B6FE0);
  static const green = Color(0xFF2E9E5B);
  static const red = Color(0xFFC0392B);

  static Color statusColor(String s) {
    switch (s) {
      case 'Dikonfirmasi':
        return const Color(0xFF6B7280);
      case 'Diproses':
        return blue;
      case 'Selesai':
        return green;
      case 'Dibatalkan':
        return red;
      default:
        return primary;
    }
  }

  static Color statusBg(String s) => statusColor(s).withOpacity(0.12);
}
