import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';

import 'firebase_options.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'app/theme/app_theme.dart';
import 'data/services/auth_service.dart';
import 'data/services/shop_service.dart';
import 'data/services/product_service.dart';
import 'data/services/order_service.dart';
import 'data/services/user_service.dart';
import 'data/services/category_service.dart';
import 'data/services/complaint_service.dart';
import 'app/modules/customer/cart/cart_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Register app-wide services once, before any GetPage binding needs them.
  Get.put(AuthService(), permanent: true);
  Get.put(ShopService(), permanent: true);
  Get.put(ProductService(), permanent: true);
  Get.put(OrderService(), permanent: true);
  Get.put(UserService(), permanent: true);
  Get.put(CategoryService(), permanent: true);
  Get.put(ComplaintService(), permanent: true);
  Get.put(CartController(), permanent: true); // survives navigation across shop/checkout screens

  runApp(const ZenMartProApp());
}

class ZenMartProApp extends StatelessWidget {
  const ZenMartProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Zen Mart Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
      defaultTransition: Transition.cupertino,
    );
  }
}
