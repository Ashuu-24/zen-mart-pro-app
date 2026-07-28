import 'package:get/get.dart';

import '../modules/splash/splash_view.dart';
import '../modules/splash/splash_controller.dart';
import '../modules/auth/login/login_view.dart';
import '../modules/auth/login/login_controller.dart';
import '../modules/auth/signup/signup_view.dart';
import '../modules/auth/signup/signup_controller.dart';
import '../modules/auth/forgot_password/forgot_password_view.dart';
import '../modules/auth/otp/otp_view.dart';
import '../modules/auth/otp/otp_controller.dart';
import '../modules/admin/admin_dashboard_view.dart';
import '../modules/vendor/vendor_dashboard_view.dart';
import '../modules/customer/customer_home_view.dart';
import '../modules/rider/rider_dashboard_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: BindingsBuilder(() {
        Get.put(SplashController());
      }),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: BindingsBuilder(() {
        Get.put(LoginController());
      }),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupView(),
      binding: BindingsBuilder(() {
        Get.put(SignupController());
      }),
    ),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordView(),
    ),
    GetPage(
      name: AppRoutes.otp,
      page: () => const OtpView(),
      binding: BindingsBuilder(() {
        Get.put(OtpController());
      }),
    ),
    GetPage(
      name: AppRoutes.adminDashboard,
      page: () => const AdminDashboardView(),
    ),
    GetPage(
      name: AppRoutes.vendorDashboard,
      page: () => const VendorDashboardView(),
    ),
    GetPage(
      name: AppRoutes.customerHome,
      page: () => const CustomerHomeView(),
    ),
    GetPage(
      name: AppRoutes.riderDashboard,
      page: () => const RiderDashboardView(),
    ),
  ];
}
