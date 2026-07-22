import 'package:app_school_dorm/app/data/providers/user_api_provider.dart';
import 'package:get/get.dart';

import '../controllers/infos_controller.dart';

class InfosBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserApiProvider>(() => UserApiProvider());
    Get.lazyPut<InfosController>(() => InfosController());
  }
}
