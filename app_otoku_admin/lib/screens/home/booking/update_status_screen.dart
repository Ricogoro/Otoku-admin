import 'package:flutter/material.dart';
import '../../../services/api_service.dart';
import '../../../utils/app_colors.dart';
import '../../../widgets/booking_card.dart';
import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_button.dart';

class UpdateStatusScreen extends StatefulWidget {
  final Booking booking;
  const UpdateStatusScreen({super.key, required this.booking});
  @override
  State<UpdateStatusScreen> createState() => _UpdateStatusScreenState();
}

class _UpdateStatusScreenState extends State<UpdateStatusScreen> {
  late String _selected = widget.booking.status;
  bool _done = false;

  Future<void> _confirm() async {
    await ApiService().updateBookingStatus(widget.booking, _selected);
    setState(() => _done = true);
  }

  @override
  Widget build(BuildContext context) => _done ? _success(context) : _form(context);

  Widget _form(BuildContext context) => Scaffold(
        appBar: const CustomAppBar(title: 'Ubah Status Booking', showBack: true),
        body: Column(children: [
          Expanded(
            child: ListView(padding: const EdgeInsets.all(16), children: [
              Text('${widget.booking.id} · ${widget.booking.customer}', style: const TextStyle(fontSize: 12, color: AppColors.muted)),
              const SizedBox(height: 12),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('Status saat ini', style: TextStyle(fontSize: 12)),
                StatusChip(widget.booking.status),
              ]),
              const SizedBox(height: 16),
              const Text('Pilih status baru', style: TextStyle(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              for (final s in ApiService.statuses)
                GestureDetector(
                  onTap: () => setState(() => _selected = s),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _selected == s ? AppColors.primary : AppColors.border, width: _selected == s ? 1.5 : 1),
                    ),
                    child: Row(children: [
                      Icon(_selected == s ? Icons.radio_button_checked : Icons.radio_button_off, size: 18, color: _selected == s ? AppColors.primary : AppColors.muted),
                      const SizedBox(width: 10),
                      Expanded(child: Text(s, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                      StatusChip(s),
                    ]),
                  ),
                ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Expanded(child: CustomButton(label: 'Batal', outlined: true, onPressed: () => Navigator.pop(context))),
              const SizedBox(width: 12),
              Expanded(child: CustomButton(label: 'Konfirmasi', onPressed: _selected == widget.booking.status ? null : _confirm)),
            ]),
          ),
        ]),
      );

  Widget _success(BuildContext context) => Scaffold(
        appBar: const CustomAppBar(title: 'OtoKu Admin', subtitle: 'Panel Admin · Booking'),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            const SizedBox(height: 24),
            const CircleAvatar(radius: 32, backgroundColor: AppColors.green, child: Icon(Icons.check, color: Colors.white, size: 32)),
            const SizedBox(height: 16),
            const Text('Status Berhasil Diubah!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            const Text('Perubahan tersimpan dan terlihat oleh pengguna serta mitra terkait.',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.muted)),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
              child: Column(children: [
                for (final r in [('No. Booking', '#${widget.booking.id}'), ('Pengguna', widget.booking.customer), ('Kendaraan', widget.booking.vehicle), ('Status baru', _selected)])
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(r.$1, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                      Text(r.$2, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                    ]),
                  ),
              ]),
            ),
            const Spacer(),
            CustomButton(label: 'Kembali ke Rincian', icon: Icons.arrow_forward, onPressed: () => Navigator.pop(context)),
            const SizedBox(height: 8),
            CustomButton(label: 'Lihat Semua Booking', outlined: true, onPressed: () => Navigator.popUntil(context, (r) => r.isFirst)),
          ]),
        ),
      );
}
