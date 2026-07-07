import '../../repository/user_repository.dart';
import '../models/booking_request.dart';

class BookingService {
  BookingService({UserRepository? repository}) : _repository = repository ?? UserRepository();

  final UserRepository _repository;

  List<BookingRequest> getBookings() {
    return _repository.fetchBookings().map(
      (booking) => BookingRequest(
        userName: booking.userName,
        phoneNumber: booking.phoneNumber,
        location: booking.location,
        service: booking.service,
        status: booking.status,
        providerName: booking.providerName,
      ),
    ).toList();
  }

  BookingRequest createBooking({
    required String userName,
    required String phoneNumber,
    required String location,
    required String service,
    required String providerName,
  }) {
    final booking = _repository.createBooking(
      userName: userName,
      phoneNumber: phoneNumber,
      location: location,
      service: service,
      providerName: providerName,
    );

    return BookingRequest(
      userName: booking.userName,
      phoneNumber: booking.phoneNumber,
      location: booking.location,
      service: booking.service,
      status: booking.status,
      providerName: booking.providerName,
    );
  }
}