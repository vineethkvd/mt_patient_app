import '../../../core/helpers/cache_helper/app_cache_helper.dart';
import '../../../core/helpers/encryption/app_encryption_helper.dart';
import '../../../core/helpers/network/api_endpoints.dart';
import '../../../core/helpers/network/network_api_services.dart';

class HomeRepository {
  final _apiService = NetworkApiServices();
  final appDecryptHelper = AppEncryptionHelper();
  final appCacheHelper = AppCacheHelper();

  ///Get patients
  Future<dynamic> fetchPatient() async {
    final encryptToken = await appCacheHelper.getData("token");
    dynamic response = await _apiService.getApi(
        ApiEndPoints.baseURL + ApiEndPoints.patientList,
      token:encryptToken
    );
    return response;
  }
}
