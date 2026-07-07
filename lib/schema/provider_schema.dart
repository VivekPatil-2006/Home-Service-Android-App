class ProviderSchema {
  const ProviderSchema({
    required this.name,
    required this.phone,
    required this.age,
    required this.service,
    required this.location,
    this.active = true,
  });

  final String name;
  final String phone;
  final String age;
  final String service;
  final String location;
  final bool active;

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'age': age,
      'service': service,
      'location': location,
      'active': active,
    };
  }

  factory ProviderSchema.fromMap(Map<String, dynamic> map) {
    return ProviderSchema(
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      age: map['age'] ?? '',
      service: map['service'] ?? '',
      location: map['location'] ?? '',
      active: map['active'] ?? true,
    );
  }
}