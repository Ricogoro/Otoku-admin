// Data contoh (mock). Ganti isi method dengan panggilan HTTP ke backend OtoKu.
class Booking {
  final String id, customer, plate, vehicle, service, workshop, schedule;
  String status;
  Booking(this.id, this.customer, this.plate, this.vehicle, this.service, this.workshop, this.schedule, this.status);
}

class ServiceItem {
  final String name, category, description;
  final int minutes;
  bool active;
  ServiceItem(this.name, this.category, this.minutes, this.description, {this.active = true});
}

class ApiService {
  static const baseUrl = 'https://api.otoku.id'; // TODO: sesuaikan
  static const statuses = ['Menunggu', 'Dikonfirmasi', 'Diproses', 'Selesai', 'Dibatalkan'];

  static final List<Booking> _bookings = [
    Booking('BK-2411-024', 'Raka Pratama', 'B 1234 XYZ', 'Honda Vario 125 · 2021', 'Servis Berkala & Ganti Oli',
        'Bengkel Maju Jaya Motor', 'Sab, 21 Nov 2026 · 10.00 WIB', 'Menunggu'),
    Booking('BK-2411-023', 'Sinta Maharani', 'B 2045 KLM', 'Toyota Avanza · 2019', 'Tune Up & Spooring',
        'Bengkel Sejahtera Auto', 'Jum, 20 Nov 2026 · 13.30 WIB', 'Diproses'),
    Booking('BK-2411-021', 'Dimas Wijaya', 'D 3321 PQR', 'Yamaha NMAX · 2022', 'Servis Rem',
        'Bengkel Prima Motor', 'Kam, 19 Nov 2026 · 09.00 WIB', 'Selesai'),
    Booking('BK-2411-020', 'Rina Oktavia', 'F 8841 ABC', 'Daihatsu Xenia · 2018', 'Servis AC Mobil',
        'Bengkel Sejahtera Auto', 'Rab, 18 Nov 2026 · 11.00 WIB', 'Dikonfirmasi'),
  ];

  static final List<ServiceItem> _services = [
    ServiceItem('Servis Berkala', 'Mobil & Motor', 60, 'Pemeriksaan rutin sesuai jadwal perawatan kendaraan.'),
    ServiceItem('Ganti Oli', 'Mobil & Motor', 30, 'Penggantian oli mesin dan filter oli.'),
    ServiceItem('Tune Up Mesin', 'Mobil', 90, 'Penyetelan mesin agar performa optimal.'),
    ServiceItem('Servis Rem', 'Mobil & Motor', 50, 'Pemeriksaan kampas dan minyak rem.'),
    ServiceItem('Servis AC Mobil', 'Mobil', 75, 'Pengecekan freon dan kompresor AC.', active: false),
  ];

  Future<List<Booking>> getBookings() async => _bookings;
  Future<List<ServiceItem>> getServices() async => _services;
  Future<void> updateBookingStatus(Booking b, String status) async => b.status = status;
  Future<void> addService(ServiceItem s) async => _services.add(s);
  Future<bool> login(String email, String password) async => email.isNotEmpty && password.isNotEmpty; // TODO: POST /auth/login
}
