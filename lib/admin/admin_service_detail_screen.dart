import 'package:flutter/material.dart';

class AdminServiceDetailScreen extends StatelessWidget {
  final String name;
  final String desc;
  final IconData icon;
  const AdminServiceDetailScreen({super.key, required this.name, required this.desc, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D28D9),
        title: const Text('Service Details', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 38,
              backgroundColor: const Color(0xFF6D28D9).withOpacity(0.13),
              child: Icon(icon, color: const Color(0xFF6D28D9), size: 38),
            ),
            const SizedBox(height: 18),
            Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(desc, style: const TextStyle(fontSize: 16, color: Colors.black87)),
            const SizedBox(height: 32),
            // Add more details/actions here
          ],
        ),
      ),
    );
  }
}
