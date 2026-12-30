import 'user_geolocation_model.dart';

class UserAddressModel {
  final UserGeolocationModel geolocation;
  final String city;
  final String street;
  final int number;
  final String zipcode;

  const UserAddressModel({
    required this.geolocation,
    required this.city,
    required this.street,
    required this.number,
    required this.zipcode,
  });

  factory UserAddressModel.fromJson(Map<String, dynamic> json) {
    return UserAddressModel(
      geolocation: UserGeolocationModel.fromJson(
        json['geolocation'] as Map<String, dynamic>,
      ),
      city: json['city'] as String,
      street: json['street'] as String,
      number: json['number'] as int,
      zipcode: json['zipcode'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'geolocation': geolocation.toJson(),
      'city': city,
      'street': street,
      'number': number,
      'zipcode': zipcode,
    };
  }
}
