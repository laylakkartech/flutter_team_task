import '../../data/models/login_response_model.dart';

abstract class AuthRepo {
  Future<LoginResponseModel> login({
    required String username,
    required String password,
  });

  Future<void> logout();
}
