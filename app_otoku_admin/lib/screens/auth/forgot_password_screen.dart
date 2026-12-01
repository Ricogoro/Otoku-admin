import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_button.dart';

Widget sheetHeader(BuildContext c, IconData icon, String title, String sub) => Row(children: [
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        Text(sub, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
      ])),
      IconButton(icon: const Icon(Icons.close, size: 18), onPressed: () => Navigator.pop(c)),
    ]);

void showForgotPasswordSheet(BuildContext context) => showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (c) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          sheetHeader(c, Icons.lock_reset, 'Lupa Kata Sandi?', 'Akun Admin dikelola oleh pengelola sistem.'),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(10)),
            child: const Text('Untuk alasan keamanan, kata sandi Admin diatur ulang oleh pengelola sistem. Hubungi kontak berikut:\n\nsupport.admin@otoku.id',
                style: TextStyle(fontSize: 12, height: 1.5)),
          ),
          const SizedBox(height: 16),
          CustomButton(label: 'Mengerti', onPressed: () => Navigator.pop(c)),
        ]),
      ),
    );
