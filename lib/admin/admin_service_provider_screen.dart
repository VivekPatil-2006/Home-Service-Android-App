import 'package:flutter/material.dart';

import 'admin_provider_create_screen.dart';
import 'admin_provider_detail_screen.dart';
import 'models/admin_service_provider.dart';
import 'services/admin_provider_service.dart';

class AdminServiceProviderScreen extends StatefulWidget {
  const AdminServiceProviderScreen({super.key});

  @override
  State<AdminServiceProviderScreen> createState() => _AdminServiceProviderScreenState();
}

class _AdminServiceProviderScreenState extends State<AdminServiceProviderScreen> {
  final AdminProviderService _providerService = AdminProviderService();

  void _refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final providers = _providerService.getAllProviders();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D28D9),
        title: const Text('Service Providers', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        iconTheme: const IconThemeData(color: Colors.white, size: 28, weight: 700),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Tap a provider to view or delete. Use the switch to activate/deactivate.', style: TextStyle(fontSize: 16, height: 1.4)),
          const SizedBox(height: 16),
          for (final provider in providers) ...[
            _ProviderCard(
              provider: provider,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => AdminProviderDetailScreen(
                      provider: provider,
                      providerService: _providerService,
                      onChanged: _refresh,
                    ),
                  ),
                );
              },
              onActiveChanged: (active) {
                _providerService.setProviderActive(provider.phone, active);
                _refresh();
              },
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6D28D9),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => AdminProviderCreateScreen(
                providerService: _providerService,
                onCreated: _refresh,
              ),
            ),
          );
        },
        tooltip: 'Create Provider',
      ),
    );
  }
}

class _ProviderCard extends StatelessWidget {
  final AdminServiceProvider provider;
  final VoidCallback onTap;
  final ValueChanged<bool> onActiveChanged;

  const _ProviderCard({
    required this.provider,
    required this.onTap,
    required this.onActiveChanged,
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
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFF6D28D9).withOpacity(0.13),
                child: const Icon(Icons.person, color: Color(0xFF6D28D9)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            provider.name,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (!provider.active)
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.13),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'Inactive',
                                style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.w600),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(provider.service, style: TextStyle(color: Colors.grey.shade700)),
                    const SizedBox(height: 4),
                    Text(provider.phone, style: TextStyle(color: Colors.grey.shade600, fontSize: 12.5)),
                  ],
                ),
              ),
              Switch(
                value: provider.active,
                onChanged: onActiveChanged,
                activeColor: const Color(0xFF6D28D9),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}