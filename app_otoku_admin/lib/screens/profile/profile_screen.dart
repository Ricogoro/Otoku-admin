import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_appbar.dart';
import '../auth/login_screen.dart';
import '../home/notification_screen.dart';

class ProfileScreen extends StatelessWidget {
  final ValueChanged<int>? onNavigate;
  const ProfileScreen({super.key, this.onNavigate});

  Widget _info(IconData i, String t, String v) => ListTile(
        dense: true,
        leading: Icon(i, size: 18, color: AppColors.muted),
        title: Text(t, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        subtitle: Text(v, style: const TextStyle(fontSize: 10)),
      );

  Widget _box(List<Widget> c) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
        child: Column(children: c),
      );

  void _logout(BuildContext context) => showDialog(
        context: context,
        builder: (c) => AlertDialog(
          icon: const Icon(Icons.logout, color: AppColors.red),
          title: const Text('Keluar dari OtoKu Admin?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          content: const Text('Anda perlu masuk kembali dengan kata sandi untuk mengelola booking.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c), child: const Text('Batal')),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: AppColors.red),
              onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginScreen()), (r) => false),
              child: const Text('Keluar'),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const CustomAppBar(title: 'Profil Admin', subtitle: 'Panel Admin · Akun', showBell: true),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          _box([
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(children: [
                const CircleAvatar(radius: 26, backgroundColor: AppColors.primarySoft, child: Text('AO', style: TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.w800))),
                const SizedBox(width: 14),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                  Text('Admin OtoKu', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                  Text('admin@otoku.id', style: TextStyle(fontSize: 11, color: AppColors.muted)),
                  Text('Admin Operasional', style: TextStyle(fontSize: 10, color: AppColors.primaryDark)),
                ]),
              ]),
            ),
          ]),
          const Text('Informasi Akun', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          _box([
            _info(Icons.verified_user_outlined, 'Hak akses', 'Kelola data booking & informasi layanan'),
            _info(Icons.login, 'Terakhir masuk', 'Rabu, 18 Nov 2026 · 08.00 WIB'),
            _info(Icons.info_outline, 'Versi aplikasi', 'OtoKu Admin 1.0 (prototype)'),
          ]),
          const Text('Pintasan', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          _box([
            ListTile(leading: const Icon(Icons.notifications_none, color: AppColors.primary), title: const Text('Notifikasi', style: TextStyle(fontSize: 13)),
                trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationScreen()))),
            ListTile(leading: const Icon(Icons.history, color: AppColors.primary), title: const Text('Riwayat booking selesai', style: TextStyle(fontSize: 13)),
                trailing: const Icon(Icons.chevron_right), onTap: () => onNavigate?.call(1)),
            ListTile(leading: const Icon(Icons.build_outlined, color: AppColors.primary), title: const Text('Kelola layanan', style: TextStyle(fontSize: 13)),
                trailing: const Icon(Icons.chevron_right), onTap: () => onNavigate?.call(2)),
          ]),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48), foregroundColor: AppColors.red, side: const BorderSide(color: AppColors.red)),
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout, size: 18),
            label: const Text('Keluar', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ]),
      );
}
