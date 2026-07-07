import '../../repository/admin_repository.dart';
import '../../schema/provider_schema.dart';
import '../models/admin_service_provider.dart';

class AdminProviderService {
  AdminProviderService({AdminRepository? repository}) : _repository = repository ?? AdminRepository();

  final AdminRepository _repository;

  List<AdminServiceProvider> getAllProviders() {
    return _repository.fetchAllProviders().map(
      (provider) => AdminServiceProvider(
        name: provider.name,
        phone: provider.phone,
        age: provider.age,
        location: provider.location,
        service: provider.service,
        active: provider.active ?? true,
      ),
    ).toList();
  }

  void setProviderActive(String phone, bool active) {
    final all = getAllProviders();
    final provider = all.firstWhere((p) => p.phone == phone, orElse: () => all.first);
    updateProvider(provider.copyWith(active: active));
  }

  void addProvider(AdminServiceProvider provider) {
    _repository.addProvider(provider);
  }

  void deleteProvider(String phone) {
    _repository.deleteProvider(phone);
  }

  void updateProvider(AdminServiceProvider updatedProvider) {
    _repository.updateProvider(
      ProviderSchema(
        name: updatedProvider.name,
        phone: updatedProvider.phone,
        age: updatedProvider.age,
        service: updatedProvider.service,
        location: updatedProvider.location,
        active: updatedProvider.active,
      ),
    );
  }
}