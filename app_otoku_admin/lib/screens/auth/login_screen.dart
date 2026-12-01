import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../home/main_screen.dart';
import 'forgot_password_screen.dart';
import 'help_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController(text: 'admin@otoku.id');
  final _pass = TextEditingController(text: 'password123');
  bool _hide = true, _remember = true, _loading = false;

  Future<void> _login() async {
    setState(() => _loading = true);
    final ok = await ApiService().login(_email.text, _pass.text);
    if (!mounted) return;
    setState(() => _loading = false);
    if (ok) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Email atau kata sandi salah.')));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(children: [
              Container(
                width: 64, height: 64,
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(18)),
                child: const Icon(Icons.settings_suggest, color: Colors.white, size: 36),
              ),
              const SizedBox(height: 14),
              const Text('OtoKu Admin', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              const Text('Kelola booking servis dan informasi layanan dengan mudah',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.muted)),
              const SizedBox(height: 28),
              CustomTextField(label: 'Email Admin', controller: _email, prefix: Icons.mail_outline),
              CustomTextField(
                label: 'Kata Sandi', controller: _pass, obscure: _hide, prefix: Icons.lock_outline,
                suffix: IconButton(icon: Icon(_hide ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 18),
                    onPressed: () => setState(() => _hide = !_hide)),
              ),
              Row(children: [
                Checkbox(value: _remember, activeColor: AppColors.primary, onChanged: (v) => setState(() => _remember = v!)),
                const Text('Ingat saya', style: TextStyle(fontSize: 12)),
                const Spacer(),
                TextButton(onPressed: () => showForgotPasswordSheet(context), child: const Text('Lupa kata sandi?', style: TextStyle(fontSize: 12, color: AppColors.primaryDark))),
              ]),
              const SizedBox(height: 8),
              CustomButton(label: _loading ? 'Memproses...' : 'Masuk sebagai Admin', icon: Icons.arrow_forward, onPressed: _loading ? null : _login),
              const SizedBox(height: 20),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                TextButton(onPressed: () => showHelpSheet(context), child: const Text('Bantuan Admin', style: TextStyle(fontSize: 12, color: AppColors.muted))),
                TextButton(onPressed: () => showStatusGuideSheet(context), child: const Text('Panduan Status', style: TextStyle(fontSize: 12, color: AppColors.muted))),
              ]),
            ]),
          ),
        ),
      );
}
