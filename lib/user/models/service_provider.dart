class ServiceProvider {
  const ServiceProvider({
    required this.name,
    required this.service,
    required this.distanceKm,
    required this.rating,
    required this.phone,
    required this.location,
    required this.about,
  });

  final String name;
  final String service;
  final double distanceKm;
  final double rating;
  final String phone;
  final String location;
  final String about;
}