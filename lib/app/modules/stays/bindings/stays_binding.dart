import 'package:get/get.dart';

import '../controllers/stays_controller.dart';

class StaysBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StaysController>(
      () => StaysController(),
    );
  }
}
