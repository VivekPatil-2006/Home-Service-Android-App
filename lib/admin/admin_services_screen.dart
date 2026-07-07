import 'package:flutter/material.dart';

import '../comman/info_tile.dart';
import 'admin_service_create_screen.dart';
import 'admin_service_detail_screen.dart';

class AdminServicesScreen extends StatefulWidget {
  const AdminServicesScreen({super.key});

  @override
  State<AdminServicesScreen> createState() => _AdminServicesScreenState();
}

class _AdminServicesScreenState extends State<AdminServicesScreen> {
  final List<Map<String, dynamic>> _services = [
    {
      'name': 'Salon Service',
      'desc': 'Add or edit salon related service data.',
      'icon': Icons.cut,
    },
    {
      'name': 'Cleaning & Pest Control',
      'desc': 'Add or edit cleaning service data.',
      'icon': Icons.cleaning_services_outlined,
    },
    {
      'name': 'Appliance Repair',
      'desc': 'Add or edit appliance service data.',
      'icon': Icons.build_outlined,
    },
    {
      'name': 'Painting & Wall Maker',
      'desc': 'Add or edit painting service data.',
      'icon': Icons.format_paint_outlined,
    },
  ];

  void _addService() async {
    final result = await Navigator.of(context).push<Map<String, dynamic>>(
      MaterialPageRoute(builder: (_) => const AdminServiceCreateScreen()),
    );
    if (result != null) {
      setState(() {
        _services.add({
          'name': result['name'],
          'desc': result['desc'],
          'icon': _iconFromString(result['icon']) ?? Icons.miscellaneous_services_outlined,
        });
      });
    }
  }

  IconData? _iconFromString(String? iconName) {
    if (iconName == null || iconName.isEmpty) return null;
    // Add more icon mappings as needed
    switch (iconName) {
      case 'cut':
        return Icons.cut;
      case 'cleaning_services_outlined':
        return Icons.cleaning_services_outlined;
      case 'build_outlined':
        return Icons.build_outlined;
      case 'format_paint_outlined':
        return Icons.format_paint_outlined;
      default:
        return Icons.miscellaneous_services_outlined;
    }
  }

  void _showServiceDetail(Map<String, dynamic> service) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AdminServiceDetailScreen(
          name: service['name'],
          desc: service['desc'],
          icon: service['icon'],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D28D9),
        title: const Text('Services', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        iconTheme: const IconThemeData(color: Colors.white, size: 28, weight: 700),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF6D28D9).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.miscellaneous_services_outlined, color: Color(0xFF6D28D9), size: 32),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Text(
                  'Manage Services',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: Color(0xFF6D28D9)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Service Management',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6D28D9)),
                ),
                SizedBox(height: 8),
                Text(
                  'Add, edit, or remove service categories. Tap a service below to manage its details and offerings.',
                  style: TextStyle(fontSize: 15, color: Colors.black87, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          ..._services.asMap().entries.map((entry) {
            final idx = entry.key;
            final service = entry.value;
            return Column(
              children: [
                _ServiceTile(
                  icon: service['icon'],
                  title: service['name'],
                  subtitle: service['desc'],
                  onTap: () => _showServiceDetail(service),
                ),
                if (idx != _services.length - 1) const SizedBox(height: 16),
              ],
            );
          }),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6D28D9),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: _addService,
        tooltip: 'Add Service',
      ),
    );
  }
}

class _ServiceTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ServiceTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF6D28D9).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: const Color(0xFF6D28D9), size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Text(subtitle, style: TextStyle(
                        fontSize: 13.5, color: Colors.grey, height: 1.4)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey,
                  size: 18),
            ],
          ),
        ),
      ),
    );
  }
}