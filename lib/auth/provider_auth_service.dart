class ProviderAuthService {
  bool canContinue({
    required String name,
    required String phone,
    required String age,
    required String service,
    required String location,
  }) {
    return name.trim().isNotEmpty &&
        phone.trim().length == 10 &&
        age.trim().isNotEmpty &&
        service.trim().isNotEmpty &&
        location.trim().isNotEmpty;
  }
}