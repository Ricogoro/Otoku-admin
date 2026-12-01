import 'package:flutter/material.dart';
import '../../../services/api_service.dart';
import '../../../utils/app_colors.dart';
import '../../../widgets/booking_card.dart';
import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_button.dart';
import 'update_status_screen.dart';

class BookingDetailScreen extends StatefulWidget {
  final Booking booking;
  const BookingDetailScreen({super.key, required this.booking});
  @override
  State<BookingDetailScreen> createState() => _BookingDetailScreenState();
}

class _BookingDetailScreenState extends State<BookingDetailScreen> {
  Widget _row(String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(k, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
          Flexible(child: Text(v, textAlign: TextAlign.right, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
        ]),
      );

  Widget _card(String title, List<Widget> children) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          ...children,
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;
    return Scaffold(
      appBar: const CustomAppBar(title: 'Rincian Booking', subtitle: 'Panel Admin · Booking', showBack: true),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('#${b.id}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          StatusChip(b.status),
        ]),
        const SizedBox(height: 12),
        _card('Pengguna & Kendaraan', [
          _row('Pengguna', b.customer),
          _row('Kendaraan', b.vehicle),
          _row('Plat nomor', b.plate),
        ]),
        _card('Layanan & Mekanik', [
          _row('Jenis layanan', b.service),
          _row('Bengkel', b.workshop),
        ]),
        _card('Jadwal & Lokasi', [_row('Jadwal', b.schedule)]),
        const SizedBox(height: 8),
        CustomButton(
          label: 'Ubah Status',
          icon: Icons.arrow_forward,
          onPressed: () async {
            await Navigator.push(context, MaterialPageRoute(builder: (_) => UpdateStatusScreen(booking: b)));
            setState(() {});
          },
        ),
      ]),
    );
  }
}
