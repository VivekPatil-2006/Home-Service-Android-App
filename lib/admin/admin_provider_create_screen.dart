import 'package:flutter/material.dart';
import 'models/admin_service_provider.dart';
import 'services/admin_provider_service.dart';

class AdminProviderCreateScreen extends StatefulWidget {
  final AdminProviderService providerService;
  final VoidCallback onCreated;
  const AdminProviderCreateScreen({super.key, required this.providerService, required this.onCreated});

  @override
  State<AdminProviderCreateScreen> createState() => _AdminProviderCreateScreenState();
}

class _AdminProviderCreateScreenState extends State<AdminProviderCreateScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _active = true;

  void _save() {
    if (_nameController.text.isEmpty || _phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill all fields.')));
      return;
    }
    widget.providerService.addProvider(AdminServiceProvider(
      name: _nameController.text,
      phone: _phoneController.text,
      active: _active,
    ));
    widget.onCreated();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D28D9),
        title: const Text('Create Provider', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Provider Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Checkbox(
                  value: _active,
                  onChanged: (val) => setState(() => _active = val ?? true),
                ),
                const Text('Active'),
              ],
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6D28D9),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              onPressed: _save,
              child: const Text('Create Provider'),
            ),
          ],
        ),
      ),
    );
  }
}
