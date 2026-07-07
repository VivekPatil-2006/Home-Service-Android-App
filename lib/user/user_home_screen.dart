import 'package:flutter/material.dart';

import 'services/booking_service.dart';
import 'services/user_catalog_service.dart';
import 'user_account_screen.dart';
import 'user_booking_screen.dart';
import 'user_service_home_screen.dart';

class UserHomeScreen extends StatefulWidget {
  const UserHomeScreen({super.key});

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  int _index = 0;
  final UserCatalogService _catalogService = UserCatalogService();
  final BookingService _bookingService = BookingService();

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      UserServiceHomeScreen(
        catalogService: _catalogService,
        bookingService: _bookingService,
      ),
      UserBookingScreen(bookingService: _bookingService),
      const UserAccountScreen(),
    ];

    return Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF6D28D9),
          title: const Text('User App', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          iconTheme: const IconThemeData(color: Colors.white, size: 28, weight: 700),
        ),
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Booking'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Account'),
        ],
      ),
    );
  }
}