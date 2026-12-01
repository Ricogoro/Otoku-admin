import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_appbar.dart';
import '../../widgets/custom_button.dart';

class ServiceDetailScreen extends StatefulWidget {
  final ServiceItem service;
  const ServiceDetailScreen({super.key, required this.service});
  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  Widget _field(String k, String v) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.border)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(k, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
          Text(v, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    return Scaffold(
      appBar: const CustomAppBar(title: 'Detail Layanan', showBack: true),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(s.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Tampilkan di aplikasi pengguna', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          subtitle: const Text('Nonaktifkan bila layanan sedang tidak tersedia.', style: TextStyle(fontSize: 10)),
          value: s.active,
          onChanged: (v) => setState(() => s.active = v),
        ),
        const SizedBox(height: 8),
        _field('Nama Layanan', s.name),
        _field('Kategori Kendaraan', s.category),
        _field('Estimasi Durasi', '${s.minutes} menit'),
        _field('Deskripsi', s.description),
      ]),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          Expanded(child: CustomButton(label: 'Batal', outlined: true, onPressed: () => Navigator.pop(context))),
          const SizedBox(width: 12),
          Expanded(child: CustomButton(label: 'Simpan', onPressed: () => Navigator.pop(context))),
        ]),
      ),
    );
  }
}
