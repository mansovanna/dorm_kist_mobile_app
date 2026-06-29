import 'package:app_school_dorm/app/data/providers/auth_provider.dart';
import 'package:get/get.dart';

import '../controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthProvider>(() => AuthProvider());
    Get.lazyPut<SplashController>(() => SplashController());
  }
}
