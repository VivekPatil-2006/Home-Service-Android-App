import 'package:flutter/material.dart';

import 'models/service_provider.dart';
import 'services/booking_service.dart';

class UserBookingFormScreen extends StatefulWidget {
  const UserBookingFormScreen({
    super.key,
    required this.serviceType,
    required this.provider,
    required this.bookingService,
  });

  final String serviceType;
  final ServiceProvider provider;
  final BookingService bookingService;

  @override
  State<UserBookingFormScreen> createState() => _UserBookingFormScreenState();
}

class _UserBookingFormScreenState extends State<UserBookingFormScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();
  final _detailsController = TextEditingController();
  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  void _submitBooking() {
    if (_nameController.text.trim().isEmpty ||
        _phoneController.text.trim().isEmpty ||
        _locationController.text.trim().isEmpty ||
        _detailsController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields.')),
      );
      return;
    }

    widget.bookingService.createBooking(
      userName: _nameController.text,
      phoneNumber: _phoneController.text,
      location: _locationController.text,
      service: widget.serviceType,
      providerName: widget.provider.name,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Booking created for ${widget.provider.name}.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D28D9),
        title: const Text('Book Service', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        iconTheme: const IconThemeData(color: Colors.white, size: 28, weight: 700),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _BookingSummaryCard(serviceType: widget.serviceType, provider: widget.provider),
          const SizedBox(height: 18),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Full name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            decoration: const InputDecoration(
              labelText: 'Phone number',
              border: OutlineInputBorder(),
              counterText: '',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _locationController,
            decoration: const InputDecoration(
              labelText: 'Current location',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _detailsController,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'What do you want to do?',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _submitBooking,
            child: const Text('Submit booking'),
          ),
        ],
      ),
    );
  }
}

class _BookingSummaryCard extends StatelessWidget {
  const _BookingSummaryCard({required this.serviceType, required this.provider});

  final String serviceType;
  final ServiceProvider provider;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Booking summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          Text('Service: $serviceType'),
          Text('Provider: ${provider.name}'),
          Text('Phone: ${provider.phone}'),
        ],
      ),
    );
  }
}