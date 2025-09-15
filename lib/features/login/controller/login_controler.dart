import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

import '../../../core/helpers/cache_helper/app_cache_helper.dart';
import '../../../core/helpers/encryption/app_encryption_helper.dart';
import '../../../core/helpers/routes/app_route_path.dart';
import '../../../core/helpers/service/device_info.dart';
import '../repository/login_repo.dart';

class LoginProvider extends ChangeNotifier {
  final AppCacheHelper _appCacheHelper = AppCacheHelper();
  final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool passwordVisible = true;
  bool loading = false;
  final appEncryptionHelper = AppEncryptionHelper();
  void updateVisibility() {
    passwordVisible = !passwordVisible;
    notifyListeners();
  }

  final _api = LoginRepo();
  final appCacheHelper = AppCacheHelper();

  ///Api
  ///login
  final deviceInfo = DeviceInfo();
  Future<void> loginApi({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    try {
      loading = true;
      notifyListeners();
      final response = await _api.loginRepo(email: email, password: password);

      if (response != null && response['status'] == 200) {
        if (response['data']['status'] == true) {
          await _appCacheHelper.saveData(
              key: 'token', value: '${response['data']['token']}');
          if (!context.mounted) return;
          _showToast('${response['data']['message']}');
          context.go(RoutesPath.home);
        } else {
          _showToast(
            response['data']["message"] ?? "Fails",
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: "Unexpected error occurred",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
          textColor: Colors.white,
          fontSize: 16.0,
        );

        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  void _showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  @override
  void dispose() {
    emailController.clear();
    passwordController.clear();
    super.dispose();
  }
}
