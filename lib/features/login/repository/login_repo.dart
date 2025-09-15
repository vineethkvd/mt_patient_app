import '../../../core/helpers/cache_helper/app_cache_helper.dart';
import '../../../core/helpers/encryption/app_encryption_helper.dart';
import '../../../core/helpers/network/api_endpoints.dart';
import '../../../core/helpers/network/network_api_services.dart';

class LoginRepo {
  final _apiService = NetworkApiServices();
  final appDecryptHelper = AppEncryptionHelper();
  final appCacheHelper = AppCacheHelper();

  ///login
  Future<dynamic> loginRepo({
    required String email,
    required String password,
  }) async {
    Map<String, dynamic> data = {"username": email, "password": password};
    dynamic response = await _apiService.postApi(
      data,
      ApiEndPoints.baseURL + ApiEndPoints.login,
    );
    return response;
  }
}
