import 'package:flutter/material.dart';
import 'admin_app_settings_screen.dart';
import 'admin_change_password_screen.dart';
import 'admin_login_screen.dart';
import 'admin_support_screen.dart';

class AdminProfileScreen extends StatelessWidget {
  const AdminProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D28D9),
        title: null,
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // Profile Card
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 38,
                  backgroundColor: Color(0xFF6D28D9),
                  child: Icon(Icons.admin_panel_settings, color: Colors.white, size: 40),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Admin', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('admin@fixora.com', style: TextStyle(fontSize: 15, color: Colors.black54)),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.verified_user, color: Color(0xFF6D28D9), size: 18),
                          SizedBox(width: 6),
                          Text('Role: Super Admin', style: TextStyle(fontSize: 14, color: Color(0xFF6D28D9), fontWeight: FontWeight.w600)),
                        ],
                      ),
                      SizedBox(height: 6),
                      Text('Last login: 30 Apr 2026', style: TextStyle(fontSize: 13, color: Colors.grey)),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.settings, color: Color(0xFF6D28D9)),
                  onPressed: () {
                    // Future: Open settings
                  },
                  tooltip: 'Settings',
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          // Quick Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _ProfileActionButton(
                icon: Icons.lock_reset,
                label: 'Change Password',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const AdminChangePasswordScreen()),
                  );
                },
              ),
              _ProfileActionButton(
                icon: Icons.settings_applications_outlined,
                label: 'App Settings',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const AdminAppSettingsScreen()),
                  );
                },
              ),
              _ProfileActionButton(
                icon: Icons.logout,
                label: 'Logout',
                onTap: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute<void>(builder: (_) => const AdminLoginScreen()),
                    (route) => false,
                  );
                },
              ),
            ],
          ),
          // Import new screens
          // import 'admin_change_password_screen.dart';
          // import 'admin_app_settings_screen.dart';
          const SizedBox(height: 32),
          // Section: Support & Complaints
          const Text('Support & Complaints', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          const SizedBox(height: 10),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 2,
            child: ListTile(
              leading: const Icon(Icons.support_agent_outlined, color: Color(0xFF6D28D9)),
              title: const Text('Complaints & Support'),
              subtitle: const Text('Handle customer issues and app support.'),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const AdminSupportScreen()),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          // Section: About
          const Text('About', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          const SizedBox(height: 10),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 2,
            child: ListTile(
              leading: const Icon(Icons.info_outline, color: Color(0xFF6D28D9)),
              title: const Text('App Version'),
              subtitle: const Text('1.0.0'),
            ),
          ),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 2,
            child: ListTile(
              leading: const Icon(Icons.privacy_tip_outlined, color: Color(0xFF6D28D9)),
              title: const Text('Privacy Policy'),
              onTap: () {
                // Future: Open privacy policy
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ProfileActionButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Ink(
          decoration: BoxDecoration(
            color: const Color(0xFF6D28D9).withOpacity(0.09),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(icon, color: const Color(0xFF6D28D9)),
            onPressed: onTap,
            iconSize: 28,
            tooltip: label,
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
