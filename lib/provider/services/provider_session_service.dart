import '../../repository/provider_repository.dart';
import '../../schema/provider_schema.dart';
import '../models/provider_profile.dart';

class ProviderSessionService {
  ProviderSessionService({ProviderRepository? repository}) : _repository = repository ?? ProviderRepository();

  final ProviderRepository _repository;

  ProviderProfile? get profile {
    final schema = _repository.fetchProfile();
    if (schema == null) {
      return null;
    }

    return ProviderProfile(
      name: schema.name,
      phone: schema.phone,
      age: schema.age,
      service: schema.service,
      location: schema.location,
    );
  }

  bool get hasProfile => profile != null;

  void saveProfile(ProviderProfile profile) {
    _repository.saveProfile(
      ProviderSchema(
        name: profile.name,
        phone: profile.phone,
        age: profile.age,
        service: profile.service,
        location: profile.location,
      ),
    );
  }

  void clear() {
    _repository.clearProfile();
  }
}