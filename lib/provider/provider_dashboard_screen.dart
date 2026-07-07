import 'package:flutter/material.dart';

class ProviderDashboardScreen extends StatelessWidget {
  const ProviderDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.dashboard, size: 80, color: Color(0xFF6D28D9)),
          SizedBox(height: 24),
          Text('Dashboard (Provider)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          SizedBox(height: 8),
          Text('Summary and quick stats will appear here.', style: TextStyle(fontSize: 15)),
        ],
      ),
    );
  }
}
