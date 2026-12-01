import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_button.dart';
import 'forgot_password_screen.dart';

void _sheet(BuildContext context, Widget Function(BuildContext) b) => showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (c) => Padding(padding: const EdgeInsets.all(20), child: b(c)),
    );

void showHelpSheet(BuildContext context) => _sheet(context, (c) {
      Widget row(IconData i, String t, String v) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(10)),
            child: Row(children: [
              Icon(i, size: 16, color: AppColors.muted),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
                Text(v, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              ]),
            ]),
          );
      return Column(mainAxisSize: MainAxisSize.min, children: [
        sheetHeader(c, Icons.support_agent, 'Bantuan Admin', 'Tim pengelola sistem OtoKu siap membantu.'),
        const SizedBox(height: 14),
        row(Icons.mail_outline, 'Email pengelola sistem', 'support.admin@otoku.id'),
        row(Icons.access_time, 'Jam layanan', 'Senin–Jumat · 08.00–17.00 WIB'),
        row(Icons.timer_outlined, 'Waktu respons', 'Maksimal 1×24 jam kerja'),
        const SizedBox(height: 8),
        CustomButton(label: 'Buka Panduan Admin', outlined: true, onPressed: () { Navigator.pop(c); showStatusGuideSheet(context); }),
        const SizedBox(height: 8),
        CustomButton(label: 'Mengerti', onPressed: () => Navigator.pop(c)),
      ]);
    });

void showStatusGuideSheet(BuildContext context) => _sheet(context, (c) {
      const items = [
        ('Menunggu', 'Booking baru masuk, belum dicek Admin atau mitra.'),
        ('Dikonfirmasi', 'Jadwal dan bengkel/mekanik sudah dipastikan.'),
        ('Diproses', 'Kendaraan sedang dikerjakan oleh mitra.'),
        ('Selesai', 'Servis selesai dan booking ditutup.'),
        ('Dibatalkan', 'Booking tidak dilanjutkan oleh pengguna atau Admin.'),
      ];
      return Column(mainAxisSize: MainAxisSize.min, children: [
        sheetHeader(c, Icons.menu_book_outlined, 'Panduan Status', '5 status booking sesuai SRS OtoKu.'),
        const SizedBox(height: 12),
        for (final i in items)
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(radius: 5, backgroundColor: AppColors.statusColor(i.$1)),
            title: Text(i.$1, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.statusColor(i.$1))),
            subtitle: Text(i.$2, style: const TextStyle(fontSize: 11)),
          ),
        const SizedBox(height: 8),
        CustomButton(label: 'Mengerti', onPressed: () => Navigator.pop(c)),
      ]);
    });
