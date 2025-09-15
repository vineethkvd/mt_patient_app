import '../../../core/helpers/cache_helper/app_cache_helper.dart';
import '../../../core/helpers/encryption/app_encryption_helper.dart';
import '../../../core/helpers/network/api_endpoints.dart';
import '../../../core/helpers/network/network_api_services.dart';

class RegisterRepo {
  final _apiService = NetworkApiServices();
  final appDecryptHelper = AppEncryptionHelper();
  final appCacheHelper = AppCacheHelper();

  ///get branch
  Future<dynamic> fetchBranch() async {
    final encryptToken = await appCacheHelper.getData("token");
    dynamic response = await _apiService.getApi(
        ApiEndPoints.baseURL + ApiEndPoints.branchList,
        token: encryptToken);
    return response;
  }

  ///get treatment
  Future<dynamic> fetchTreatment() async {
    final encryptToken = await appCacheHelper.getData("token");
    dynamic response = await _apiService.getApi(
        ApiEndPoints.baseURL + ApiEndPoints.treatmentList,
        token: encryptToken);
    return response;
  }

  ///register
  Future<dynamic> registerPatient({
    required Map<String, dynamic> data,
  }) async {
    final encryptToken = await appCacheHelper.getData("token");
    dynamic response = await _apiService.postApi(
        data, ApiEndPoints.baseURL + ApiEndPoints.patientUpdate,
        token: encryptToken);
    return response;
  }
}
