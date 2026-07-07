import 'mongodb_service.dart';
import '../schema/booking_schema.dart';
import '../schema/provider_schema.dart';

class UserRepository {
  UserRepository({MongoDBService? mongoService})
      : _mongoService = mongoService ?? MongoDBService(),
        _providers = [],
        _bookings = [] {
    _initializeFallbackData();
  }

  final MongoDBService _mongoService;
  static const String _providersCollection = 'providers';
  static const String _bookingsCollection = 'bookings';

  final List<ProviderSchema> _providers;
  final List<BookingSchema> _bookings;

  void _initializeFallbackData() {
    if (_providers.isNotEmpty) return; // Already initialized

    _providers.addAll([
      const ProviderSchema(
        name: 'Aman Sharma',
        phone: '9876543210',
        age: '29',
        service: 'Plumbing Services',
        location: 'Lat: 18.5204, Lon: 73.8567',
      ),
      const ProviderSchema(
        name: 'Neha Verma',
        phone: '9876501234',
        age: '31',
        service: 'Cleaning & Pest Control',
        location: 'Lat: 18.5150, Lon: 73.8490',
      ),
      const ProviderSchema(
        name: 'Ravi Deshmukh',
        phone: '9876512345',
        age: '34',
        service: 'Painting & Wall Maker',
        location: 'Lat: 18.5280, Lon: 73.8620',
      ),
      const ProviderSchema(
        name: 'Priya Kulkarni',
        phone: '9876523456',
        age: '28',
        service: 'Salon Service',
        location: 'Lat: 18.5220, Lon: 73.8580',
      ),
      const ProviderSchema(
        name: 'Suresh Patil',
        phone: '9876534567',
        age: '38',
        service: 'Appliance Repair',
        location: 'Lat: 18.5175, Lon: 73.8544',
      ),
      const ProviderSchema(
        name: 'Karan Jadhav',
        phone: '9876545678',
        age: '32',
        service: 'Movers & Storage',
        location: 'Lat: 18.5300, Lon: 73.8700',
      ),
    ]);

    _bookings.addAll([
      const BookingSchema(
        userName: 'Vivek Kumar',
        phoneNumber: '9999999999',
        location: 'Baner, Pune',
        service: 'Painting & Wall Maker',
        providerName: 'Ravi Deshmukh',
        status: 'Pending',
      ),
      const BookingSchema(
        userName: 'Anita Sharma',
        phoneNumber: '8888888888',
        location: 'Kothrud, Pune',
        service: 'Cleaning & Pest Control',
        providerName: 'Neha Verma',
        status: 'Accepted',
      ),
    ]);
  }

  /// Synchronous fetch from in-memory cache
  List<ProviderSchema> fetchProviders() {
    return List<ProviderSchema>.unmodifiable(_providers);
  }

  /// Synchronous fetch for service type
  List<ProviderSchema> fetchProvidersForService(String serviceType) {
    final normalized = serviceType.toLowerCase();
    return _providers.where((provider) {
      return provider.service.toLowerCase() == normalized ||
          provider.service.toLowerCase().contains(normalized) ||
          normalized.contains(provider.service.toLowerCase());
    }).toList();
  }

  /// Synchronous fetch popular providers
  List<ProviderSchema> fetchPopularProviders() {
    return _providers.take(4).toList();
  }

  /// Synchronous fetch bookings
  List<BookingSchema> fetchBookings() {
    return List<BookingSchema>.unmodifiable(_bookings);
  }

  /// Create booking and sync to MongoDB
  BookingSchema createBooking({
    required String userName,
    required String phoneNumber,
    required String location,
    required String service,
    required String providerName,
  }) {
    final booking = BookingSchema(
      userName: userName.trim(),
      phoneNumber: phoneNumber.trim(),
      location: location.trim(),
      service: service.trim(),
      providerName: providerName.trim(),
      status: 'Pending',
    );

    _bookings.add(booking);

    /// Fire and forget - sync to MongoDB in background
    _syncBookingToMongoDB(booking);

    return booking;
  }

  /// Async initialization - load from MongoDB
  Future<void> initializeFromMongoDB() async {
    try {
      // Load providers from MongoDB
      final providerDocs = await _mongoService.find(_providersCollection);
      if (providerDocs.isNotEmpty) {
        _providers.clear();
        for (final doc in providerDocs) {
          _providers.add(_docToProvider(doc));
        }
      }

      // Load bookings from MongoDB
      final bookingDocs = await _mongoService.find(_bookingsCollection);
      if (bookingDocs.isNotEmpty) {
        _bookings.clear();
        for (final doc in bookingDocs) {
          _bookings.add(_docToBooking(doc));
        }
      }


    } catch (e) {
    }
  }

  /// Sync providers to MongoDB
  Future<void> syncProvidersToMongoDB() async {
    try {
      for (final provider in _providers) {
        await _mongoService.insertOne(
          _providersCollection,
          provider.toMap(),
        );
      }

    } catch (e) {
    }
  }

  /// Sync single booking to MongoDB
  Future<void> _syncBookingToMongoDB(BookingSchema booking) async {
    try {
      await _mongoService.insertOne(
        _bookingsCollection,
        booking.toMap(),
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

  BookingSchema _docToBooking(Map<String, dynamic> doc) {
    return BookingSchema(
      userName: doc['userName'] as String? ?? '',
      phoneNumber: doc['phoneNumber'] as String? ?? '',
      location: doc['location'] as String? ?? '',
      service: doc['service'] as String? ?? '',
      providerName: doc['providerName'] as String? ?? '',
      status: doc['status'] as String? ?? 'Pending',
    );
  }
}