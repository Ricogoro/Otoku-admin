import 'package:flutter/material.dart';
import '../../widgets/bottom_navigation.dart';
import '../profile/profile_screen.dart';
import '../services/service_screen.dart';
import 'booking/booking_screen.dart';
import 'dashboard_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  int _index = 0;
  void goTo(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) => Scaffold(
        body: IndexedStack(index: _index, children: [
          DashboardScreen(onNavigate: goTo),
          const BookingScreen(),
          const ServiceScreen(),
          ProfileScreen(onNavigate: goTo),
        ]),
        bottomNavigationBar: AppBottomNav(currentIndex: _index, onTap: goTo),
      );
}
