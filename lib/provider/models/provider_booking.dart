class ProviderBooking {
  const ProviderBooking({
    required this.customerName,
    required this.customerPhone,
    required this.service,
    required this.location,
    required this.status,
  });

  final String customerName;
  final String customerPhone;
  final String service;
  final String location;
  final String status;
}