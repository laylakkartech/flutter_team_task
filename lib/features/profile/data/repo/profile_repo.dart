import '../models/user_model.dart';

abstract class ProfileRepo {
  Future<UserModel> getUserById(int id);
}
