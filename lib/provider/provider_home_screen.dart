import 'package:flutter/material.dart';

import 'provider_bookings_screen.dart';
import 'provider_dashboard_screen.dart';
import 'provider_membership_screen.dart';
import 'provider_profile_screen.dart';
import 'services/provider_booking_service.dart';
import 'services/provider_session_service.dart';

class ProviderHomeScreen extends StatefulWidget {
  const ProviderHomeScreen({super.key, required this.sessionService});

  final ProviderSessionService sessionService;

  @override
  State<ProviderHomeScreen> createState() => _ProviderHomeScreenState();
}

class _ProviderHomeScreenState extends State<ProviderHomeScreen> {
  int _index = 0;
  final ProviderBookingService _bookingService = ProviderBookingService();

  @override
  Widget build(BuildContext context) {
    final profile = widget.sessionService.profile;

    final pages = <Widget>[
      const ProviderDashboardScreen(),
      ProviderBookingsScreen(bookingService: _bookingService),
      ProviderProfileScreen(sessionService: widget.sessionService),
    ];

    return Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF6D28D9),
          title: null,
          elevation: 2,
          iconTheme: const IconThemeData(color: Colors.white, size: 28, weight: 700),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const ProviderMembershipScreen()),
                );
              },
              child: const Text('Membership'),
            ),
            TextButton(
              onPressed: () {
                widget.sessionService.clear();
                Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
              },
              child: const Text('Logout'),
            ),
          ],
        ),
        body: Column(
          children: [
            if (profile != null)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F766E).withOpacity(0.10),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  'Welcome, Service Provider: ${profile.phone}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            Expanded(child: pages[_index]),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (value) => setState(() => _index = value),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            NavigationDestination(
              icon: Icon(Icons.event_note_outlined),
              selectedIcon: Icon(Icons.event_note),
              label: 'Bookings',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      );
  }
}