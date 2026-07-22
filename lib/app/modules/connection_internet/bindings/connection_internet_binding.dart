import 'package:get/get.dart';

import '../controllers/connection_internet_controller.dart';

class ConnectionInternetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConnectionInternetController>(
      () => ConnectionInternetController(),
    );
  }
}
