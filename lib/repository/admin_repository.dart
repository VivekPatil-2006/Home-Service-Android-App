import 'mongodb_service.dart';
import '../schema/provider_schema.dart';

class AdminRepository {
  AdminRepository({MongoDBService? mongoService})
      : _mongoService = mongoService ?? MongoDBService(),
        _providers = [] {
    _initializeFallbackData();
  }

  final MongoDBService _mongoService;
  static const String _providersCollection = 'admin_providers';

  final List<ProviderSchema> _providers;

  void _initializeFallbackData() {
    if (_providers.isNotEmpty) return; // Already initialized

    _providers.addAll([
      ProviderSchema(
        name: 'Aman Sharma',
        phone: '9876543210',
        age: '29',
        service: 'Plumbing Services',
        location: 'Lat: 18.5204, Lon: 73.8567',
        active: true,
      ),
      ProviderSchema(
        name: 'Neha Verma',
        phone: '9876501234',
        age: '31',
        service: 'Cleaning & Pest Control',
        location: 'Lat: 18.5150, Lon: 73.8490',
        active: false,
      ),
      ProviderSchema(
        name: 'Ravi Deshmukh',
        phone: '9876512345',
        age: '34',
        service: 'Painting & Wall Maker',
        location: 'Lat: 18.5280, Lon: 73.8620',
        active: true,
      ),
    ]);
  }

  void addProvider(provider) {
    _providers.add(provider);
  }

  List<ProviderSchema> fetchAllProviders() {
    return List<ProviderSchema>.unmodifiable(_providers);
  }

  void updateProvider(ProviderSchema updatedProvider) {
    final index = _providers.indexWhere((provider) => provider.phone == updatedProvider.phone);
    if (index != -1) {
      _providers[index] = updatedProvider;
      _syncProviderToMongoDB(updatedProvider);
    }
  }

  void deleteProvider(String phone) {
    _providers.removeWhere((provider) => provider.phone == phone);
    _syncDeleteToMongoDB(phone);
  }

  Future<void> initializeFromMongoDB() async {
    try {
      final providerDocs = await _mongoService.find(_providersCollection);
      if (providerDocs.isNotEmpty) {
        _providers.clear();
        for (final doc in providerDocs) {
          _providers.add(_docToProvider(doc));
        }
      }


    } catch (e) {
    }
  }

  Future<void> _syncProviderToMongoDB(ProviderSchema provider) async {
    try {
      await _mongoService.updateOne(
        _providersCollection,
        filter: {'phone': provider.phone},
        update: provider.toMap(),
      );

    } catch (e) {
    }
  }

  Future<void> _syncDeleteToMongoDB(String phone) async {
    try {
      await _mongoService.deleteOne(
        _providersCollection,
        filter: {'phone': phone},
      );

    } catch (e) {
    }
  }

  ProviderSchema _docToProvider(Map<String, dynamic> doc) {
    return ProviderSchema(
      name: doc['name'] as String? ?? 'Unknown',
      phone: doc['phone'] as String? ?? '',
      age: doc['age'] as String? ?? '',
      service: doc['service'] as String? ?? '',
      location: doc['location'] as String? ?? '',
    );
  }
}