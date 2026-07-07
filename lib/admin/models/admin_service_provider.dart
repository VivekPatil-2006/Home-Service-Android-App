class AdminServiceProvider {
  const AdminServiceProvider({
    required this.name,
    required this.phone,
    this.age = '',
    this.location = '',
    this.service = '',
    this.active = true,
  });

  final String name;
  final String phone;
  final String age;
  final String location;
  final String service;
  final bool active;

  AdminServiceProvider copyWith({
    String? name,
    String? phone,
    String? age,
    String? location,
    String? service,
    bool? active,
  }) {
    return AdminServiceProvider(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      age: age ?? this.age,
      location: location ?? this.location,
      service: service ?? this.service,
      active: active ?? this.active,
    );
  }
}