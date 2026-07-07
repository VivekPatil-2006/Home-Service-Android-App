class BookingRequest {
  const BookingRequest({
    required this.userName,
    required this.phoneNumber,
    required this.location,
    required this.service,
    required this.status,
    required this.providerName,
  });

  final String userName;
  final String phoneNumber;
  final String location;
  final String service;
  final String status;
  final String providerName;
}