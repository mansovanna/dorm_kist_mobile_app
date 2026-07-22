import 'package:app_school_dorm/app/data/providers/stay_api_provider.dart';
import 'package:get/get.dart';

import '../controllers/stays_controller.dart';

class StaysBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StayApiProvider>(() => StayApiProvider());
    Get.lazyPut<StaysController>(() => StaysController());
  }
}
