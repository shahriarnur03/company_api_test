import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class Company {
  int id;
  String logo;
  String name;
  String phoneNumber;
  String address;
  Company({
    required this.id,
    required this.logo,
    required this.name,
    required this.phoneNumber,
    required this.address,
  });

  factory Company.fromMap(Map<String, dynamic> c) {
    return Company(
      id: c['id'],
      logo: c['logo'],
      name: c['name'],
      phoneNumber: c['phone'],
      address: c['address'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'logo': logo,
      'name': name,
      'phone': phoneNumber,
      'address': address,
    };
  }

  String toJson() => json.encode(toMap());
}
