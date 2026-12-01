import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_appbar.dart';
import 'notification_screen.dart';

class DashboardScreen extends StatelessWidget {
  final ValueChanged<int> onNavigate;
  const DashboardScreen({super.key, required this.onNavigate});

  Widget _stat(String label, int n, Color c, IconData i) => Expanded(
        child: GestureDetector(
          onTap: () => onNavigate(1),
          child: Container(
            margin: const EdgeInsets.all(4),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(label, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
                Icon(i, size: 16, color: c),
              ]),
              const SizedBox(height: 8),
              Text('$n', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
              const Text('Lihat', style: TextStyle(fontSize: 10, color: AppColors.primaryDark, fontWeight: FontWeight.w700)),
            ]),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const CustomAppBar(title: 'OtoKu Admin', subtitle: 'Panel Admin · Beranda', showBell: true),
        body: FutureBuilder<List<Booking>>(
          future: ApiService().getBookings(),
          builder: (context, snap) {
            final list = snap.data ?? [];
            int n(String s) => list.where((b) => b.status == s).length;
            return ListView(padding: const EdgeInsets.all(16), children: [
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationScreen())),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(12)),
                  child: const Row(children: [
                    Icon(Icons.notifications_active_outlined, color: AppColors.primary),
                    SizedBox(width: 10),
                    Expanded(child: Text('Raka Pratama menunggu konfirmasi', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                  ]),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Selamat pagi, Admin!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              const Text('Pantau booking dan informasi layanan hari ini.', style: TextStyle(fontSize: 12, color: AppColors.muted)),
              const SizedBox(height: 16),
              const Text('Ringkasan booking · menggu ini', style: TextStyle(fontSize: 11, color: AppColors.muted)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Total booking', style: TextStyle(fontSize: 11, color: AppColors.muted)),
                    Text('${list.length}', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800)),
                  ]),
                  TextButton(onPressed: () => onNavigate(1), child: const Text('Lihat semua')),
                ]),
              ),
              const SizedBox(height: 8),
              Row(children: [
                _stat('Menunggu', n('Menunggu'), AppColors.primary, Icons.hourglass_empty),
                _stat('Dikonfirmasi', n('Dikonfirmasi'), AppColors.muted, Icons.check),
              ]),
              Row(children: [
                _stat('Diproses', n('Diproses'), AppColors.blue, Icons.build),
                _stat('Selesai', n('Selesai'), AppColors.green, Icons.check_circle_outline),
              ]),
            ]);
          },
        ),
      );
}
