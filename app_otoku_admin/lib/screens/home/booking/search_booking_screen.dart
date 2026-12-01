import 'package:flutter/material.dart';
import '../../../services/api_service.dart';
import '../../../utils/app_colors.dart';
import '../../../widgets/booking_card.dart';
import 'booking_detail_screen.dart';

class SearchBookingScreen extends StatefulWidget {
  const SearchBookingScreen({super.key});
  @override
  State<SearchBookingScreen> createState() => _SearchBookingScreenState();
}

class _SearchBookingScreenState extends State<SearchBookingScreen> {
  final _c = TextEditingController();
  List<Booking> _all = [];
  String _q = '';

  @override
  void initState() {
    super.initState();
    ApiService().getBookings().then((d) => setState(() => _all = d));
  }

  @override
  Widget build(BuildContext context) {
    final q = _q.toLowerCase();
    final res = q.isEmpty
        ? <Booking>[]
        : _all.where((b) => b.customer.toLowerCase().contains(q) || b.plate.toLowerCase().contains(q) || b.id.toLowerCase().contains(q)).toList();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: TextField(
          controller: _c,
          autofocus: true,
          onChanged: (v) => setState(() => _q = v),
          decoration: InputDecoration(
            hintText: 'Cari nama, plat, atau ID booking',
            prefixIcon: const Icon(Icons.search, size: 18),
            suffixIcon: _q.isEmpty ? null : IconButton(icon: const Icon(Icons.close, size: 16), onPressed: () { _c.clear(); setState(() => _q = ''); }),
          ),
        ),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        if (q.isEmpty)
          const Text('Pencarian terakhir', style: TextStyle(fontSize: 11, color: AppColors.muted))
        else
          Text('Hasil untuk "$_q" · ${res.length} booking', style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        if (q.isNotEmpty && res.isEmpty)
          const Text('Tidak ada hasil. Coba nama pengguna, plat nomor, atau ID booking lain.', style: TextStyle(color: AppColors.muted)),
        for (final b in res)
          BookingCard(booking: b, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookingDetailScreen(booking: b)))),
      ]),
    );
  }
}
