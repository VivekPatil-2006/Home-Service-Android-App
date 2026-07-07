import 'package:flutter/material.dart';

import '../auth/user_auth_service.dart';
import 'user_home_screen.dart';

class UserLoginScreen extends StatefulWidget {
  const UserLoginScreen({super.key});

  @override
  State<UserLoginScreen> createState() => _UserLoginScreenState();
}

class _UserLoginScreenState extends State<UserLoginScreen> {
  final _mobileController = TextEditingController();
  final _otpController = TextEditingController();
  final _authService = UserAuthService();
  String? _generatedOtp;
  bool _otpSent = false;

  @override
  void dispose() {
    _mobileController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _sendOtp() {
    try {
      final otp = _authService.generateOtp(_mobileController.text);
      setState(() {
        _generatedOtp = otp;
        _otpSent = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Demo OTP generated: $otp')),
      );
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString().replaceFirst('Invalid argument(s): ', ''))),
      );
    }
  }

  void _verifyOtp() {
    final isValid = _authService.verifyOtp(_otpController.text);
    if (!isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('OTP did not match. Try again.')),
      );
      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const UserHomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F3FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D28D9),
        title: const Text('User Login', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        iconTheme: const IconThemeData(color: Colors.white, size: 28, weight: 700),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
        children: [
          const SizedBox(height: 24),
          Center(
            child: Column(
              children: [
                Image.asset(
                  'assets/logo.png',
                  height: 48,
                  width: 48,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.home_repair_service, color: Color(0xFF6D28D9), size: 48),
                ),
                const SizedBox(height: 8),
                const Text(
                  'HOME SERVICE',
                  style: TextStyle(
                    color: Color(0xFFFF7F32),
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text('NestService', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
                const SizedBox(height: 4),
                const Text('Love your living!', style: TextStyle(fontSize: 15, color: Colors.black54)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFEDE7F6),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: const Text('🇮🇳', style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 8),
                const Text('+91', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _mobileController,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    style: const TextStyle(fontSize: 16),
                    decoration: const InputDecoration(
                      hintText: 'Enter your mobile number',
                      border: InputBorder.none,
                      counterText: '',
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6D28D9),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 14),
                textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              onPressed: _sendOtp,
              child: const Text('GET VERIFICATION CODE'),
            ),
          ),
          if (_otpSent) ...[
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0F766E).withOpacity(0.08),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                'Demo OTP: $_generatedOtp',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: 'Enter OTP',
                border: OutlineInputBorder(),
                counterText: '',
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: _verifyOtp,
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF6D28D9),
                side: const BorderSide(color: Color(0xFF6D28D9)),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('Verify and Continue'),
            ),
          ],
          const SizedBox(height: 32),
          Center(
            child: Text('Why Choose Us', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFEDE7F6),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [Icon(Icons.check, color: Color(0xFF6D28D9), size: 20), SizedBox(width: 8), Expanded(child: Text('Verified and vetted pros', style: TextStyle(fontSize: 15)))],),
                SizedBox(height: 8),
                Row(children: [Icon(Icons.check, color: Color(0xFF6D28D9), size: 20), SizedBox(width: 8), Expanded(child: Text('Matched to your need', style: TextStyle(fontSize: 15)))],),
                SizedBox(height: 8),
                Row(children: [Icon(Icons.check, color: Color(0xFF6D28D9), size: 20), SizedBox(width: 8), Expanded(child: Text('No Commission', style: TextStyle(fontSize: 15)))],),
                SizedBox(height: 8),
                Row(children: [Icon(Icons.check, color: Color(0xFF6D28D9), size: 20), SizedBox(width: 8), Expanded(child: Text('24/7 Customer Support', style: TextStyle(fontSize: 15)))],),
              ],
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}