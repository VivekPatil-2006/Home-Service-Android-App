import 'package:flutter/material.dart';

import 'models/service_provider.dart';
import 'services/booking_service.dart';
import 'services/user_catalog_service.dart';
import 'user_booking_form_screen.dart';

class UserServiceDetailScreen extends StatelessWidget {
  const UserServiceDetailScreen({
    super.key,
    required this.serviceType,
    required this.catalogService,
    required this.bookingService,
  });

  final String serviceType;
  final UserCatalogService catalogService;
  final BookingService bookingService;

  @override
  Widget build(BuildContext context) {
    final providers = catalogService.getProvidersFor(serviceType);

    return Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF6D28D9),
          title: Text('$serviceType Providers', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          iconTheme: const IconThemeData(color: Colors.white, size: 28, weight: 700),
        ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Select a nearby provider for your chosen service.', style: TextStyle(color: Colors.grey.shade700, height: 1.4)),
          const SizedBox(height: 16),
          for (final provider in providers) ...[
            _ProviderTile(
              provider: provider,
              onBook: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => UserBookingFormScreen(
                      serviceType: serviceType,
                      provider: provider,
                      bookingService: bookingService,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
          ],
          if (providers.isEmpty)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('No matching providers found for this service.'),
            ),
        ],
      ),
    );
  }
}

class _ProviderTile extends StatelessWidget {
  const _ProviderTile({required this.provider, required this.onBook});

  final ServiceProvider provider;
  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFF0F766E).withValues(alpha: 0.12),
                child: const Icon(Icons.person, color: Color(0xFF0F766E)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(provider.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(provider.service, style: TextStyle(color: Colors.grey.shade700)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 20),
                  Text(provider.rating.toStringAsFixed(1)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(provider.about, style: TextStyle(color: Colors.grey.shade700, height: 1.4)),
          const SizedBox(height: 8),
          Text('Phone: ${provider.phone}', style: const TextStyle(fontWeight: FontWeight.w600)),
          Text('Location: ${provider.location}', style: TextStyle(color: Colors.grey.shade700)),
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              onPressed: onBook,
              child: const Text('Book this provider'),
            ),
          ),
        ],
      ),
    );
  }
}