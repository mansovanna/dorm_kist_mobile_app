import 'package:app_school_dorm/app/data/providers/staff_api_provider.dart';
import 'package:get/get.dart';

import '../controllers/staffs_controller.dart';

class StaffsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StaffApiProvider>(() => StaffApiProvider());
    Get.lazyPut<StaffsController>(() => StaffsController());
  }
}
