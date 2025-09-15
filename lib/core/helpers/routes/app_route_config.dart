import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../features/home/view/home_page.dart';
import '../../../features/login/view/login_page.dart';
import '../../../features/register/view/registration_page.dart';
import '../../../features/splash/view/splash_screen.dart';
import 'app_route_name.dart';
import 'app_route_path.dart';

class AppRoutes {
  final GlobalKey<NavigatorState> rootNavigatorKey;
  late final GoRouter appRouter;
  AppRoutes({required this.rootNavigatorKey}) {
    appRouter = GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: RoutesPath.splash,
      routes: [
        GoRoute(
          name: RoutesName.splash,
          path: RoutesPath.splash,
          pageBuilder: (context, state) => CustomTransitionPage<void>(
            key: state.pageKey,
            child: const SplashScreen(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) =>
                    FadeTransition(opacity: animation, child: child),
          ),
        ),
        GoRoute(
          name: RoutesName.login,
          path: RoutesPath.login,
          pageBuilder: (context, state) => CustomTransitionPage<void>(
            key: state.pageKey,
            child: const LoginPage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) =>
                    FadeTransition(opacity: animation, child: child),
          ),
        ),
        GoRoute(
          name: RoutesName.home,
          path: RoutesPath.home,
          pageBuilder: (context, state) => CustomTransitionPage<void>(
            key: state.pageKey,
            child: const HomePage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) =>
                    FadeTransition(opacity: animation, child: child),
          ),
        ),
        GoRoute(
          name: RoutesName.register,
          path: RoutesPath.register,
          pageBuilder: (context, state) => CustomTransitionPage<void>(
            key: state.pageKey,
            child: const RegistrationPage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) =>
                    FadeTransition(opacity: animation, child: child),
          ),
        ),
      ],
    );
  }
}
