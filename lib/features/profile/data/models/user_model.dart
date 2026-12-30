import 'user_address_model.dart';
import 'user_name_model.dart';

class UserModel {
  final int id;
  final String email;
  final String username;
  final UserNameModel name;
  final UserAddressModel address;
  final String phone;

  const UserModel({
    required this.id,
    required this.email,
    required this.username,
    required this.name,
    required this.address,
    required this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      email: json['email'] as String,
      username: json['username'] as String,
      name: UserNameModel.fromJson(json['name'] as Map<String, dynamic>),
      address: UserAddressModel.fromJson(
        json['address'] as Map<String, dynamic>,
      ),
      phone: json['phone'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'username': username,
      'name': name.toJson(),
      'address': address.toJson(),
      'phone': phone,
    };
  }
}
