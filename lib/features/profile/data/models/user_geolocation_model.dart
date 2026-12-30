class UserGeolocationModel {
  final String lat;
  final String long;

  const UserGeolocationModel({required this.lat, required this.long});

  factory UserGeolocationModel.fromJson(Map<String, dynamic> json) {
    return UserGeolocationModel(
      lat: json['lat'] as String,
      long: json['long'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'lat': lat, 'long': long};
  }
}
