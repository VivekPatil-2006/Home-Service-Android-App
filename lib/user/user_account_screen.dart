import 'package:flutter/material.dart';

import '../comman/info_tile.dart';
import '../comman/section_header.dart';

class UserAccountScreen extends StatelessWidget {
  const UserAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        SectionHeader(title: 'Account'),
        SizedBox(height: 12),
        InfoTile(title: 'Profile', subtitle: 'Edit user details and preferences'),
        InfoTile(title: 'Notifications', subtitle: 'View OTPs and service alerts'),
        InfoTile(title: 'Terms & conditions', subtitle: 'Static informational screen'),
        InfoTile(title: 'Privacy policy', subtitle: 'Static informational screen'),
        InfoTile(title: 'About app', subtitle: 'Static informational screen'),
      ],
    );
  }
}