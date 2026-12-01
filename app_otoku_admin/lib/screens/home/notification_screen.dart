import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_appbar.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const _items = [
    (Icons.notifications_active_outlined, 'Booking baru masuk', '#BK-2411-024 · Raka Pratama menunggu konfirmasi.', '08.12 WIB', true),
    (Icons.build_outlined, 'Servis sedang diproses', '#BK-2411-023 · Bengkel Sejahtera Auto mulai mengerjakan servis.', '07.30 WIB', true),
    (Icons.check_circle_outline, 'Servis selesai', '#BK-2411-021 · Bengkel Prima Motor menandai servis selesai.', 'Kemarin, 16.20 WIB', false),
    (Icons.edit_note, 'Layanan dinonaktifkan', 'Servis AC Mobil tidak ditampilkan di aplikasi pengguna.', 'Kemarin, 10.05 WIB', false),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const CustomAppBar(title: 'Notifikasi', subtitle: 'Pembaruan booking & layanan', showBack: true),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [
            Text('2 belum dibaca', style: TextStyle(fontSize: 11, color: AppColors.primaryDark)),
            Text('Tandai semua dibaca', style: TextStyle(fontSize: 11, color: AppColors.green)),
          ]),
          const SizedBox(height: 12),
          for (final n in _items)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: n.$5 ? AppColors.primarySoft : AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border)),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(n.$1, color: AppColors.primary, size: 20),
                const SizedBox(width: 10),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(n.$2, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                  Text(n.$3, style: const TextStyle(fontSize: 11)),
                  const SizedBox(height: 2),
                  Text(n.$4, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
                ])),
              ]),
            ),
        ]),
      );
}
