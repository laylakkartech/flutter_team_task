class UserNameModel {
  final String firstName;
  final String lastName;

  const UserNameModel({required this.firstName, required this.lastName});

  factory UserNameModel.fromJson(Map<String, dynamic> json) {
    return UserNameModel(
      firstName: json['firstname'] as String,
      lastName: json['lastname'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'firstname': firstName, 'lastname': lastName};
  }
}
