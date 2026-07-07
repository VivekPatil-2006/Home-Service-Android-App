import '../../repository/provider_repository.dart';
import '../models/provider_booking.dart';

class ProviderBookingService {
  ProviderBookingService({ProviderRepository? repository}) : _repository = repository ?? ProviderRepository();

  final ProviderRepository _repository;

  List<ProviderBooking> getPendingBookings() {
    return _repository.fetchPendingBookings().map(_mapBooking).toList();
  }

  List<ProviderBooking> getAllBookings() {
    return _repository.fetchAllBookings().map(_mapBooking).toList();
  }

  ProviderBooking _mapBooking(dynamic booking) {
    return ProviderBooking(
      customerName: booking.userName as String,
      customerPhone: booking.phoneNumber as String,
      service: booking.service as String,
      location: booking.location as String,
      status: booking.status as String,
    );
  }
}