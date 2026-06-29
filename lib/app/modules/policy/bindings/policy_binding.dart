import 'package:app_school_dorm/app/data/providers/policy_api_provider.dart';
import 'package:get/get.dart';

import '../controllers/policy_controller.dart';

class PolicyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PolicyApiProvider>(() => PolicyApiProvider());
    Get.lazyPut<PolicyController>(() => PolicyController());
  }
}
