import 'package:flutter/material.dart';
import 'screens/splash/splash_screen.dart';
import 'utils/app_theme.dart';

void main() => runApp(const OtoKuAdminApp());

class OtoKuAdminApp extends StatelessWidget {
  const OtoKuAdminApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'OtoKu Admin',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const SplashScreen(),
      );
}
