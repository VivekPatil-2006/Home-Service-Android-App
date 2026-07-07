import 'package:flutter/material.dart';

class AdminServiceCreateScreen extends StatefulWidget {
  const AdminServiceCreateScreen({super.key});

  @override
  State<AdminServiceCreateScreen> createState() => _AdminServiceCreateScreenState();
}

class _AdminServiceCreateScreenState extends State<AdminServiceCreateScreen> {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _iconController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _iconController.dispose();
    super.dispose();
  }

  void _saveService() {
    if (_nameController.text.isEmpty || _descController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill all fields.')));
      return;
    }
    // Simulate save
    Navigator.of(context).pop({
      'name': _nameController.text,
      'desc': _descController.text,
      'icon': _iconController.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D28D9),
        title: const Text('Create Service', style: TextStyle(color: Colors.white)),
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
                labelText: 'Service Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _descController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _iconController,
              decoration: const InputDecoration(
                labelText: 'Icon (Material Icon name, optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6D28D9),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              onPressed: _saveService,
              child: const Text('Create Service'),
            ),
          ],
        ),
      ),
    );
  }
}
