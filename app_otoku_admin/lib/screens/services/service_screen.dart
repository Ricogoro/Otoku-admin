import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_appbar.dart';
import '../../widgets/custom_button.dart';
import 'add_service_screen.dart';
import 'service_detail_screen.dart';

class ServiceScreen extends StatefulWidget {
  const ServiceScreen({super.key});
  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  List<ServiceItem> _items = [];

  Future<void> _load() async {
    final d = await ApiService().getServices();
    if (mounted) setState(() => _items = List.of(d));
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const CustomAppBar(title: 'Kelola Layanan', subtitle: 'Panel Admin · Informasi Layanan', showBell: true),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
            child: const Text('Atur layanan yang tampil agar pengguna bisa membuat booking servis.', style: TextStyle(fontSize: 12)),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(46), side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
            onPressed: () async {
              await Navigator.push(context, MaterialPageRoute(builder: (_) => const AddServiceScreen()));
              _load();
            },
            child: const Text('+ Tambah Layanan', style: TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Daftar Layanan', style: TextStyle(fontWeight: FontWeight.w800)),
            Text('${_items.length} layanan', style: const TextStyle(fontSize: 11, color: AppColors.muted)),
          ]),
          const SizedBox(height: 8),
          for (final s in _items)
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ServiceDetailScreen(service: s))),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                child: Row(children: [
                  const Icon(Icons.build_outlined, color: AppColors.primary),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(s.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                    Text('${s.category} · ${s.minutes} menit', style: const TextStyle(fontSize: 10, color: AppColors.muted)),
                    Text(s.active ? 'Aktif di aplikasi' : 'Nonaktif', style: TextStyle(fontSize: 10, color: s.active ? AppColors.green : AppColors.muted)),
                  ])),
                  Switch(value: s.active, onChanged: (v) => setState(() => s.active = v)),
                ]),
              ),
            ),
        ]),
      );
}
