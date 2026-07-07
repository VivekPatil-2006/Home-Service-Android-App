import 'package:flutter/material.dart';

import '../comman/info_tile.dart';

class AdminSupportScreen extends StatelessWidget {
  const AdminSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFFF6F5FA),
        appBar: AppBar(
          backgroundColor: const Color(0xFF6D28D9),
          title: const Text('Support', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          centerTitle: true,
          elevation: 2,
          iconTheme: const IconThemeData(color: Colors.white, size: 28, weight: 700),
          titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF6D28D9).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.support_agent_outlined, color: Color(0xFF6D28D9), size: 32),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Text(
                  'Support & Complaints',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: Color(0xFF6D28D9)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Admin Support Overview',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6D28D9)),
                ),
                SizedBox(height: 8),
                Text(
                  'This section allows you to manage all user complaints, help desk tickets, and system notices. Respond promptly to customer issues, track unresolved queries, and keep users informed with important updates. Use the tools below to access each support area.',
                  style: TextStyle(fontSize: 15, color: Colors.black87, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const InfoTile(
            title: 'Customer complaints',
            subtitle: 'Review and respond to complaints. View complaint details, assign status, and resolve issues to improve user satisfaction.',
          ),
          const InfoTile(
            title: 'Help desk',
            subtitle: 'Track unresolved user questions. Assign queries to support staff and ensure timely responses.',
          ),
          const InfoTile(
            title: 'System notices',
            subtitle: 'View and manage important system-wide announcements and static support information for all users.',
          ),
        ],
      ),
    );
  }
}
