class UserSchema {
  const UserSchema({
    required this.name,
    required this.phoneNumber,
    required this.location,
    required this.service,
    required this.status,
  });

  final String name;
  final String phoneNumber;
  final String location;
  final String service;
  final String status;

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phoneNumber': phoneNumber,
      'location': location,
      'service': service,
      'status': status,
    };
  }
}