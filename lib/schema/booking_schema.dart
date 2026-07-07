class BookingSchema {
  const BookingSchema({
    required this.userName,
    required this.phoneNumber,
    required this.location,
    required this.service,
    required this.providerName,
    required this.status,
  });

  final String userName;
  final String phoneNumber;
  final String location;
  final String service;
  final String providerName;
  final String status;

  Map<String, dynamic> toMap() {
    return {
      'userName': userName,
      'phoneNumber': phoneNumber,
      'location': location,
      'service': service,
      'providerName': providerName,
      'status': status,
    };
  }
}