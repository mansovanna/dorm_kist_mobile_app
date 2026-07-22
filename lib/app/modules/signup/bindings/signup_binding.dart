import 'package:app_school_dorm/app/data/providers/auth_provider.dart';
import 'package:get/get.dart';

import '../controllers/signup_controller.dart';

class SignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthProvider>(() => AuthProvider());
    Get.lazyPut<SignupController>(() => SignupController());
  }
}
