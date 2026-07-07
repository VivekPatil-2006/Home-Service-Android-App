import 'package:flutter/material.dart';

import '../comman/section_header.dart';
import 'models/provider_booking.dart';
import 'services/provider_booking_service.dart';

class ProviderBookingsScreen extends StatelessWidget {
  const ProviderBookingsScreen({super.key, required this.bookingService});

  final ProviderBookingService bookingService;

  @override
  Widget build(BuildContext context) {
    final bookings = bookingService.getPendingBookings();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SectionHeader(title: 'Incoming bookings'),
        const SizedBox(height: 12),
        for (final booking in bookings) ...[
          _BookingTile(booking: booking),
          const SizedBox(height: 12),
        ],
        if (bookings.isEmpty)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('No pending bookings available right now.'),
          ),
      ],
    );
  }
}

class _BookingTile extends StatelessWidget {
  const _BookingTile({required this.booking});

  final ProviderBooking booking;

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
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: const Color(0xFF0F766E).withValues(alpha: 0.14),
                child: const Icon(Icons.receipt_long_outlined, color: Color(0xFF0F766E)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(booking.customerName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text(booking.service, style: TextStyle(color: Colors.grey.shade700)),
                  ],
                ),
              ),
              Chip(label: Text(booking.status)),
            ],
          ),
          const SizedBox(height: 10),
          Text('Phone: ${booking.customerPhone}'),
          Text('Location: ${booking.location}'),
        ],
      ),
    );
  }
}