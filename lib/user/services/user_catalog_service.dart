import '../../repository/user_repository.dart';
import '../models/service_category.dart';
import '../models/service_provider.dart';

class UserCatalogService {
  UserCatalogService({UserRepository? repository}) : _repository = repository ?? UserRepository();

  final UserRepository _repository;

  List<ServiceCategory> getCategories() {
    return const [
      ServiceCategory(name: 'Salon Service', icon: 'content_cut', colorValue: 0xFF0F766E),
      ServiceCategory(name: 'Plumbing Services', icon: 'plumbing', colorValue: 0xFF2563EB),
      ServiceCategory(name: 'Appliance Repair', icon: 'electrical_services', colorValue: 0xFFB45309),
      ServiceCategory(name: 'Cleaning & Pest Control', icon: 'cleaning_services', colorValue: 0xFF15803D),
      ServiceCategory(name: 'Safety Service', icon: 'security', colorValue: 0xFF7C3AED),
      ServiceCategory(name: 'Movers & Storage', icon: 'moving', colorValue: 0xFFDC2626),
      ServiceCategory(name: 'Renovation & Fabrication', icon: 'construction', colorValue: 0xFFEA580C),
      ServiceCategory(name: 'Painting & Wall Maker', icon: 'format_paint', colorValue: 0xFFDB2777),
    ];
  }

  List<ServiceProvider> getProvidersFor(String serviceType) {
    return _repository.fetchProvidersForService(serviceType).map(_mapProvider).toList();
  }

  List<ServiceProvider> getPopularProviders() {
    return _repository.fetchPopularProviders().map(_mapProvider).toList();
  }

  ServiceProvider _mapProvider(dynamic provider) {
    final service = provider.service as String;
    final metrics = _metricsForService(service);

    return ServiceProvider(
      name: provider.name as String,
      service: service,
      distanceKm: metrics.$1,
      rating: metrics.$2,
      phone: provider.phone as String,
      location: provider.location as String,
      about: metrics.$3,
    );
  }

  (double, double, String) _metricsForService(String service) {
    switch (service) {
      case 'Plumbing Services':
        return (2.4, 4.8, 'Fast response for leaks, taps, and bathroom repairs.');
      case 'Cleaning & Pest Control':
        return (1.8, 4.9, 'Home cleaning, deep cleaning, and pest control services.');
      case 'Painting & Wall Maker':
        return (3.1, 4.7, 'Interior walls, repainting, touch-ups, and texture work.');
      case 'Salon Service':
        return (2.0, 4.9, 'At-home grooming and salon care for women and men.');
      case 'Appliance Repair':
        return (2.7, 4.6, 'Repairs for refrigerators, washing machines, and AC units.');
      default:
        return (4.2, 4.5, 'Packers and movers with local shifting support.');
    }
  }
}