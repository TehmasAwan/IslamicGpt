import 'package:get/get.dart';
import 'package:islamicgpt/features/auth/binding/auth_binding.dart';
import 'package:islamicgpt/features/auth/view/landing_view.dart';
import 'package:islamicgpt/features/auth/view/login_view.dart';
import 'package:islamicgpt/features/auth/view/register_view.dart';
import 'package:islamicgpt/features/auth/view/splash_view.dart';
import 'package:islamicgpt/features/dashboard/view/dashboard_view.dart';
import 'package:islamicgpt/features/dashboard/binding/dashboard_binding.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(name: _Paths.SPLASH, page: () => const SplashView()),
    GetPage(name: _Paths.LANDING, page: () => const LandingView()),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => const RegisterView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => DashboardView(),
      binding: DashboardBinding(),
    ),
  ];
}

