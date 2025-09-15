import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/config/styles/colors.dart';
import '../../../core/utils/shared/constant/assets_path.dart';
import '../controller/splash_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    return ChangeNotifierProvider(
      create: (context) => SplashProvider()..checkLoginStatus(context: context),
      child: Consumer<SplashProvider>(
        builder: (context, value, child) {
          final mediaQuery = MediaQuery.of(context);
          final width = mediaQuery.size.width;
          final height = mediaQuery.size.height;
          return Scaffold(
            backgroundColor: AppColor.primaryColor,
            body: SizedBox(
              height: height,
              width: width,
              child: Stack(
                children: [
                  _backgroundImage(width, height),
                  _backgroundOverlay(),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: width,
                        height: 300,
                        child: Image.asset(AssetsPath.appLogo)
                            .animate()
                            .fade()
                            .slideY(
                              duration: const Duration(milliseconds: 500),
                              begin: 1,
                              curve: Curves.easeInSine,
                            ),
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _backgroundImage(double width, double height) {
    return Image.asset(
      AssetsPath.backgroundImage,
      fit: BoxFit.fill,
      height: height,
      width: width,
    );
  }

  Widget _backgroundOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.6),
      width: double.infinity,
      height: double.infinity,
    );
  }
}
