import 'package:flutter/material.dart';

import '../comman/app_shell_card.dart';
import '../admin/admin_login_screen.dart';
import '../provider/provider_login_screen.dart';
import '../user/user_login_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF5F3EE), Color(0xFFE7F3F1), Color(0xFFD9ECE8)],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 12),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                  border: Border.all(color: const Color(0xFF0F766E).withOpacity(0.08), width: 1.2),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: const Color(0xFF0F766E),
                      child: const Icon(Icons.home_repair_service_outlined, color: Colors.white, size: 38),
                    ),
                    const SizedBox(width: 22),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Fixora',
                            style: TextStyle(
                              color: Color(0xFF0F766E),
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Choose the role flow you want to use.',
                            style: TextStyle(
                              color: Color(0xFF3B3B3B),
                              fontSize: 15.5,
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              AppShellCard(
                title: 'User Login',
                subtitle: 'OTP-based user flow with services, booking, and account screens.',
                icon: Icons.person_outline,
                accent: const Color(0xFF0F766E),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const UserLoginScreen()),
                  );
                },
              ),
              const SizedBox(height: 16),
              AppShellCard(
                title: 'Provider Login',
                subtitle: 'Provider registration/login flow with bookings and profile screens.',
                icon: Icons.handyman_outlined,
                accent: const Color(0xFFB45309),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const ProviderLoginScreen()),
                  );
                },
              ),
              const SizedBox(height: 16),
              AppShellCard(
                title: 'Admin Login',
                subtitle: 'Admin access for managing providers, services, and complaints.',
                icon: Icons.admin_panel_settings_outlined,
                accent: const Color(0xFF6D28D9),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const AdminLoginScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
