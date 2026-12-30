import 'package:byte_boutique/core/errors/app_exception.dart';
import 'package:byte_boutique/core/services/api_link.dart';
import 'package:byte_boutique/core/services/api_service.dart';

import '../models/user_model.dart';
import 'profile_repo.dart';

class ProfileRepoImpl implements ProfileRepo {
  final ApiService _apiService;

  ProfileRepoImpl({required ApiService apiService}) : _apiService = apiService;

  @override
  Future<UserModel> getUserById(int id) async {
    final response = await _apiService.get(
      baseUrl: ApiLink.fakeStoreBaseUrl,
      endpoint: '${ApiLink.users}/$id',
    );

    if (response is! Map<String, dynamic>) {
      throw const ParsingException(message: 'Invalid user response.');
    }

    try {
      return UserModel.fromJson(response);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ParsingException(message: 'Failed to process user data.');
    }
  }
}
