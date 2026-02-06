import 'dart:ffi';

class Companymodel {

  final String id;
  final String name;
  final String email;
  final Int phone;
  final String password;
  

Companymodel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
  });

  factory Companymodel.fromJson(Map<String, dynamic> json) {
    return Companymodel(
      id: json["_id"],
      name: json["name"],
      email: json["email"],
      phone: json["phone"],
      password: json ["password"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "name": name,
      "email": email,
      "phone": phone,
      "password":password,
    };
  }
}