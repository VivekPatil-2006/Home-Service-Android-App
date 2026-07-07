import 'package:flutter/material.dart';

import 'models/service_category.dart';
import 'models/service_provider.dart';
import 'services/booking_service.dart';
import 'services/user_catalog_service.dart';
import 'user_service_detail_screen.dart';

class UserServiceHomeScreen extends StatelessWidget {
  const UserServiceHomeScreen({
    super.key,
    required this.catalogService,
    required this.bookingService,
  });

  final UserCatalogService catalogService;
  final BookingService bookingService;

  @override
  Widget build(BuildContext context) {
    final categories = catalogService.getCategories();
    final providers = catalogService.getPopularProviders();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _HeroPanel(
          onViewServices: () {},
        ),
        const SizedBox(height: 18),
        const Text('Services', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: categories
              .map(
                (category) => _ServiceChip(
                  category: category,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => UserServiceDetailScreen(
                          serviceType: category.name,
                          catalogService: catalogService,
                          bookingService: bookingService,
                        ),
                      ),
                    );
                  },
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
        const Text('Popular providers', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        for (final provider in providers) ...[
          _ProviderCard(provider: provider),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({required this.onViewServices});

  final VoidCallback onViewServices;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF134E4A), Color(0xFF0F766E)],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.home_repair_service_outlined, color: Colors.white, size: 34),
          const SizedBox(height: 16),
          const Text(
            'Find the right home service',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Text(
            'Browse service categories, check nearby providers, and start booking.',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.88), fontSize: 14, height: 1.45),
          ),
          const SizedBox(height: 18),
          OutlinedButton(
            onPressed: onViewServices,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white),
            ),
            child: const Text('View services'),
          ),
        ],
      ),
    );
  }
}

class _ServiceChip extends StatelessWidget {
  const _ServiceChip({required this.category, required this.onTap});

  final ServiceCategory category;
  final VoidCallback onTap;

  IconData _iconForName(String iconName) {
    switch (iconName) {
      case 'content_cut':
        return Icons.content_cut;
      case 'plumbing':
        return Icons.plumbing_outlined;
      case 'electrical_services':
        return Icons.electrical_services_outlined;
      case 'cleaning_services':
        return Icons.cleaning_services_outlined;
      case 'security':
        return Icons.security_outlined;
      case 'moving':
        return Icons.local_shipping_outlined;
      case 'construction':
        return Icons.construction_outlined;
      case 'format_paint':
        return Icons.format_paint_outlined;
      default:
        return Icons.home_repair_service_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = Color(category.colorValue);
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          width: 160,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withValues(alpha: 0.12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(_iconForName(category.icon), color: color, size: 24),
              ),
              const SizedBox(height: 12),
              Text(category.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProviderCard extends StatelessWidget {
  const _ProviderCard({required this.provider});

  final ServiceProvider provider;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Color(0x12000000), blurRadius: 20, offset: Offset(0, 8)),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: const Color(0xFF0F766E).withValues(alpha: 0.14),
            child: const Icon(Icons.person, color: Color(0xFF0F766E)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(provider.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(provider.service, style: TextStyle(color: Colors.grey.shade700)),
                const SizedBox(height: 6),
                Text('${provider.distanceKm.toStringAsFixed(1)} km away', style: TextStyle(color: Colors.grey.shade600, fontSize: 12.5)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 20),
              Text(provider.rating.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.w700)),
            ],
          ),
        ],
      ),
    );
  }
}