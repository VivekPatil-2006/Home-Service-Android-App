import 'package:flutter/material.dart';

import 'models/booking_request.dart';
import 'services/booking_service.dart';

class UserBookingScreen extends StatelessWidget {
  const UserBookingScreen({super.key, required this.bookingService});

  final BookingService bookingService;

  @override
  Widget build(BuildContext context) {
    final bookings = bookingService.getBookings();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Booking request', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        for (final booking in bookings) ...[
          _BookingCard(booking: booking),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({required this.booking});

  final BookingRequest booking;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(booking.userName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text('Service: ${booking.service}'),
          Text('Provider: ${booking.providerName}'),
          Text('Location: ${booking.location}'),
          const SizedBox(height: 6),
          Chip(label: Text(booking.status)),
        ],
      ),
    );
  }
}