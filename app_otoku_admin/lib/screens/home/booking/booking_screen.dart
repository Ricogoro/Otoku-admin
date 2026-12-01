import 'package:flutter/material.dart';
import '../../../services/api_service.dart';
import '../../../utils/app_colors.dart';
import '../../../widgets/booking_card.dart';
import '../../../widgets/custom_appbar.dart';
import 'booking_detail_screen.dart';
import 'search_booking_screen.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  String _filter = 'Semua';
  List<Booking> _all = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final d = await ApiService().getBookings();
    if (mounted) setState(() => _all = d);
  }

  @override
  Widget build(BuildContext context) {
    final list = _filter == 'Semua' ? _all : _all.where((b) => b.status == _filter).toList();
    return Scaffold(
      appBar: const CustomAppBar(title: 'Booking Management', subtitle: 'Panel Admin · Booking', showBell: true),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchBookingScreen())),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.border)),
              child: const Row(children: [
                Icon(Icons.search, size: 18, color: AppColors.muted),
                SizedBox(width: 8),
                Text('Cari nama, plat, atau ID booking...', style: TextStyle(fontSize: 12, color: AppColors.muted)),
              ]),
            ),
          ),
        ),
        SizedBox(
          height: 34,
          child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), children: [
            for (final s in ['Semua', ...ApiService.statuses])
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(s, style: TextStyle(fontSize: 11, color: _filter == s ? Colors.white : AppColors.text)),
                  selected: _filter == s,
                  selectedColor: AppColors.primary,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _filter = s),
                ),
              ),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Daftar Booking', style: TextStyle(fontWeight: FontWeight.w800)),
            Text('${list.length} booking', style: const TextStyle(fontSize: 11, color: AppColors.muted)),
          ]),
        ),
        Expanded(
          child: list.isEmpty
              ? const Center(child: Text('Belum ada booking dengan status ini.', style: TextStyle(color: AppColors.muted)))
              : ListView(padding: const EdgeInsets.symmetric(horizontal: 16), children: [
                  for (final b in list)
                    BookingCard(
                      booking: b,
                      onTap: () async {
                        await Navigator.push(context, MaterialPageRoute(builder: (_) => BookingDetailScreen(booking: b)));
                        setState(() {});
                      },
                    ),
                ]),
        ),
      ]),
    );
  }
}
