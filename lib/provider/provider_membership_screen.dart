import 'package:flutter/material.dart';

import '../comman/info_tile.dart';

class ProviderMembershipScreen extends StatelessWidget {
  const ProviderMembershipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Membership')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          InfoTile(title: 'Basic plan', subtitle: 'Static membership screen placeholder'),
          InfoTile(title: 'Active services', subtitle: 'List of services visible to provider'),
          InfoTile(title: 'Support', subtitle: 'Help and complaint contact screen'),
        ],
      ),
    );
  }
}
