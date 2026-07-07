import 'package:flutter/material.dart';

import '../comman/info_tile.dart';
import '../auth/admin_auth_service.dart';
import 'models/admin_service_provider.dart';
import 'services/admin_provider_service.dart';

class AdminProviderDetailScreen extends StatelessWidget {
  const AdminProviderDetailScreen({
    super.key,
    required this.provider,
    required this.providerService,
    required this.onChanged,
  });

  final AdminServiceProvider provider;
  final AdminProviderService providerService;
  final VoidCallback onChanged;

  void _deleteProvider(BuildContext context) {
    final passwordController = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete provider'),
          content: TextField(
            controller: passwordController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Admin password'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final valid = AdminAuthService().verifyPassword(passwordController.text);
                if (!valid) {
                  Navigator.of(dialogContext).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Incorrect password.')),
                  );
                  return;
                }

                providerService.deleteProvider(provider.phone);
                Navigator.of(dialogContext).pop();
                onChanged();
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Service provider deleted.')),
                );
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D28D9),
        title: const Text('Provider Details', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        iconTheme: const IconThemeData(color: Colors.white, size: 28, weight: 700),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          InfoTile(title: 'Name', subtitle: provider.name),
          InfoTile(title: 'Phone', subtitle: provider.phone),
          InfoTile(title: 'Age', subtitle: provider.age),
          InfoTile(title: 'Service', subtitle: provider.service),
          InfoTile(title: 'Location', subtitle: provider.location),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => _deleteProvider(context),
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('Delete provider'),
          ),
        ],
      ),
    );
  }
}
