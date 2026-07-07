import 'dart:async';

import 'package:flutter/material.dart';

import 'admin/admin_home_screen.dart';
import 'provider/provider_login_screen.dart';
import 'provider/provider_home_screen.dart';
import 'user/user_home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fixora',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F5FA),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const AppChooserScreen()));
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F766E), Color(0xFF134E4A), Color(0xFF042F2E)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white.withOpacity(0.18)),
                  ),
                  child: const Icon(Icons.home_repair_service_outlined, color: Colors.white, size: 56),
                ),
                const SizedBox(height: 24),
                const Text('Fixora', style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                Text('Home services UI scaffold', style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 15)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppChooserScreen extends StatelessWidget {
  const AppChooserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose App Flow'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Select the app variant to preview.', style: TextStyle(fontSize: 16, height: 1.4)),
          const SizedBox(height: 20),
          _RoleCard(
            title: 'User App',
            subtitle: 'Splash, login, services, booking, and account screens.',
            icon: Icons.person_outline,
            color: const Color(0xFF0F766E),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const UserHomeScreen())),
          ),
          const SizedBox(height: 16),
          _RoleCard(
            title: 'Service Provider App',
            subtitle: 'Auth, bookings, profile, notifications, and membership.',
            icon: Icons.handyman_outlined,
            color: const Color(0xFFB45309),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProviderLoginScreen())),
          ),
          const SizedBox(height: 16),
          _RoleCard(
            title: 'Admin App',
            subtitle: 'Manage providers, services, and support screens.',
            icon: Icons.admin_panel_settings_outlined,
            color: const Color(0xFF6D28D9),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AdminHomeScreen())),
          ),
        ],
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({required this.title, required this.subtitle, required this.icon, required this.color, required this.onTap});

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 24, offset: Offset(0, 10))],
            border: Border.all(color: color.withOpacity(0.12)),
          ),
          child: Row(
            children: [
              Container(width: 56, height: 56, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(18)), child: Icon(icon, color: color, size: 30)),
              const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)), const SizedBox(height: 6), Text(subtitle, style: TextStyle(fontSize: 13.5, color: Colors.grey.shade700, height: 1.4))])),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey.shade500, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
