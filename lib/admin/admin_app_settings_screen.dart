import 'package:flutter/material.dart';

class AdminAppSettingsScreen extends StatelessWidget {
  const AdminAppSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D28D9),
        title: const Text('App Settings', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: const [
          ListTile(
            leading: Icon(Icons.notifications_active_outlined, color: Color(0xFF6D28D9)),
            title: Text('Notifications'),
            subtitle: Text('Manage notification preferences'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.color_lens_outlined, color: Color(0xFF6D28D9)),
            title: Text('Theme'),
            subtitle: Text('Light / Dark mode'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.language_outlined, color: Color(0xFF6D28D9)),
            title: Text('Language'),
            subtitle: Text('App language settings'),
          ),
        ],
      ),
    );
  }
}
