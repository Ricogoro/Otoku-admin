import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_appbar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class AddServiceScreen extends StatefulWidget {
  const AddServiceScreen({super.key});
  @override
  State<AddServiceScreen> createState() => _AddServiceScreenState();
}

class _AddServiceScreenState extends State<AddServiceScreen> {
  final _name = TextEditingController();
  final _duration = TextEditingController();
  final _desc = TextEditingController();
  String _cat = 'Motor';
  bool _active = true;

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Nama layanan wajib diisi.')));
      return;
    }
    await ApiService().addService(ServiceItem(_name.text.trim(), _cat, int.tryParse(_duration.text) ?? 30, _desc.text, active: _active));
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const CustomAppBar(title: 'Tambah Layanan', subtitle: 'Panel Admin · Layanan', showBack: true),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(10)),
            child: const Text('Layanan baru akan muncul sebagai pilihan saat pengguna membuat booking servis.', style: TextStyle(fontSize: 11)),
          ),
          CustomTextField(label: 'Nama Layanan', hint: 'Servis Injeksi', controller: _name),
          const Text('Kategori Kendaraan', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Row(children: [
            for (final c in ['Mobil', 'Motor', 'Mobil & Motor'])
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(c, style: TextStyle(fontSize: 11, color: _cat == c ? Colors.white : AppColors.text)),
                  selected: _cat == c,
                  selectedColor: AppColors.primary,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _cat = c),
                ),
              ),
          ]),
          const SizedBox(height: 14),
          CustomTextField(label: 'Estimasi Durasi (menit)', hint: '45', controller: _duration),
          CustomTextField(label: 'Deskripsi', hint: 'Pemeriksaan injektor dan throttle body', controller: _desc, maxLines: 3),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Langsung aktifkan', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            subtitle: const Text('Tampil di aplikasi pengguna setelah disimpan.', style: TextStyle(fontSize: 10)),
            value: _active,
            onChanged: (v) => setState(() => _active = v),
          ),
        ]),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Expanded(child: CustomButton(label: 'Batal', outlined: true, onPressed: () => Navigator.pop(context))),
            const SizedBox(width: 12),
            Expanded(child: CustomButton(label: 'Simpan Layanan', onPressed: _save)),
          ]),
        ),
      );
}
