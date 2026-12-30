import 'package:byte_boutique/core/errors/app_exception.dart';
import 'package:byte_boutique/core/services/api_link.dart';
import 'package:byte_boutique/core/services/api_service.dart';
import 'package:byte_boutique/core/services/shared_preferences_service.dart';

import '../models/login_response_model.dart';
import 'auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final ApiService _apiService;
  final SharedPreferencesService _preferencesService;

  AuthRepoImpl({
    required ApiService apiService,
    required SharedPreferencesService preferencesService,
  }) : _apiService = apiService,
       _preferencesService = preferencesService;

  @override
  Future<LoginResponseModel> login({
    required String username,
    required String password,
  }) async {
    final response = await _apiService.postFormData(
      baseUrl: ApiLink.dummyJsonBaseUrl,
      endpoint: ApiLink.login,
      fields: {'username': username, 'password': password},
    );

    if (response is! Map<String, dynamic>) {
      throw const ParsingException(message: 'Invalid login response.');
    }

    late final LoginResponseModel loginResponse;

    try {
      loginResponse = LoginResponseModel.fromJson(response);
    } catch (_) {
      throw const ParsingException(message: 'Failed to process login data.');
    }

    final tokensSaved = await _preferencesService.saveTokens(
      accessToken: loginResponse.accessToken,
      refreshToken: loginResponse.refreshToken,
    );

    if (!tokensSaved) {
      await _preferencesService.clearTokens();

      throw const UnknownException(
        message: 'Failed to save authentication tokens.',
      );
    }

    return loginResponse;
  }

  @override
  Future<void> logout() async {
    await _preferencesService.clearTokens();
  }
}
