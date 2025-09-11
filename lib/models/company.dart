class Company {
  int? id;
  String? logo;
  String? name;
  String? phoneNumber;
  String? address;
  Company({
     this.id,
     this.logo,
    this.name,
    this.phoneNumber,
    this.address,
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
      'name': name,
      'phone': phoneNumber,
      'address': address,
      'logo': logo,
    };
  }
}
