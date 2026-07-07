import 'mongodb_service.dart';
import '../schema/booking_schema.dart';
import '../schema/provider_schema.dart';

class ProviderRepository {
  ProviderRepository({MongoDBService? mongoService})
      : _mongoService = mongoService ?? MongoDBService(),
        _profile = null,
        _bookings = [] {
    _initializeFallbackData();
  }

  final MongoDBService _mongoService;
  static const String _profileCollection = 'provider_profiles';
  static const String _bookingsCollection = 'provider_bookings';

  ProviderSchema? _profile;
  final List<BookingSchema> _bookings;

  void _initializeFallbackData() {
    if (_bookings.isNotEmpty) return; // Already initialized

    _bookings.addAll([
      const BookingSchema(
        userName: 'Raj Patel',
        phoneNumber: '9991112222',
        location: 'Baner, Pune',
        service: 'Painting & Wall Maker',
        providerName: 'Ravi Deshmukh',
        status: 'Pending',
      ),
      const BookingSchema(
        userName: 'Pooja Singh',
        phoneNumber: '8881112222',
        location: 'Kothrud, Pune',
        service: 'Cleaning & Pest Control',
        providerName: 'Neha Verma',
        status: 'Accepted',
      ),
      const BookingSchema(
        userName: 'Vivek Kumar',
        phoneNumber: '7771112222',
        location: 'Hinjewadi, Pune',
        service: 'Appliance Repair',
        providerName: 'Suresh Patil',
        status: 'Completed',
      ),
    ]);
  }

  ProviderSchema? fetchProfile() {
    return _profile;
  }

  void saveProfile(ProviderSchema profile) {
    _profile = profile;
    _syncProfileToMongoDB(profile);
  }

  void clearProfile() {
    _profile = null;
  }

  List<BookingSchema> fetchPendingBookings() {
    return _bookings.where((booking) => booking.status.toLowerCase() == 'pending').toList();
  }

  List<BookingSchema> fetchAllBookings() {
    return List<BookingSchema>.unmodifiable(_bookings);
  }

  Future<void> initializeFromMongoDB() async {
    try {
      final profileDoc = await _mongoService.findOne(_profileCollection);
      if (profileDoc != null) {
        _profile = _docToProvider(profileDoc);
      }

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

  Future<void> _syncProfileToMongoDB(ProviderSchema profile) async {
    try {
      await _mongoService.insertOne(
        _profileCollection,
        profile.toMap(),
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