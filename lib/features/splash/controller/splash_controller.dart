import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import '../../../core/helpers/cache_helper/app_cache_helper.dart';
import '../../../core/helpers/routes/app_route_path.dart';

class SplashProvider extends ChangeNotifier {
  final AppCacheHelper _appCacheHelper = AppCacheHelper();

  Future<void> checkLoginStatus({required BuildContext context}) async {
    final String? logStatus = await _appCacheHelper.getData("token");


    await Future.delayed(
      const Duration(seconds: 3),
          () {
        if (!context.mounted) return;

        if (logStatus != null &&
            logStatus.isNotEmpty
            ) {
          context.go(RoutesPath.home);
        } else {
          context.go(RoutesPath.login);
        }
      },
    );
  }
}
