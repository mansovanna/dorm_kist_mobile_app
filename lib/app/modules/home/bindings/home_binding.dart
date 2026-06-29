import 'package:app_school_dorm/app/data/providers/announcement_api_provider.dart';
import 'package:app_school_dorm/app/data/providers/staff_api_provider.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AnnouncementApiProvider>(() => AnnouncementApiProvider());
    Get.lazyPut<StaffApiProvider>(() => StaffApiProvider());
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
