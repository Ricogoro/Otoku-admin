import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../auth/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _page = PageController();
  int _i = 0;
  static const _data = [
    (Icons.assignment_outlined, 'Kelola booking', 'Pantau dan konfirmasi booking servis dari pengguna OtoKu.'),
    (Icons.build_outlined, 'Atur layanan', 'Tambah dan aktifkan layanan agar muncul di aplikasi pengguna.'),
    (Icons.notifications_none, 'Selalu terinformasi', 'Terima notifikasi saat ada booking baru atau perubahan status.'),
  ];

  void _next() {
    if (_i == _data.length - 1) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    } else {
      _page.nextPage(duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              Expanded(
                child: PageView(
                  controller: _page,
                  onPageChanged: (v) => setState(() => _i = v),
                  children: [
                    for (final d in _data)
                      Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Container(
                          width: 120, height: 120,
                          decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(30)),
                          child: Icon(d.$1, size: 56, color: AppColors.primary),
                        ),
                        const SizedBox(height: 28),
                        Text(d.$2, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 8),
                        Text(d.$3, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted)),
                      ]),
                  ],
                ),
              ),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                for (int k = 0; k < _data.length; k++)
                  Container(
                    margin: const EdgeInsets.all(3),
                    width: k == _i ? 18 : 6, height: 6,
                    decoration: BoxDecoration(color: k == _i ? AppColors.primary : AppColors.border, borderRadius: BorderRadius.circular(3)),
                  ),
              ]),
              const SizedBox(height: 20),
              CustomButton(label: _i == _data.length - 1 ? 'Mulai' : 'Lanjut', onPressed: _next),
            ]),
          ),
        ),
      );
}
