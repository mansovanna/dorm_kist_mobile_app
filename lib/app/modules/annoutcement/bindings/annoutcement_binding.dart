import 'package:app_school_dorm/app/data/providers/announcement_api_provider.dart';
import 'package:get/get.dart';

import '../controllers/annoutcement_controller.dart';

class AnnoutcementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AnnouncementApiProvider>(() => AnnouncementApiProvider());
    Get.lazyPut<AnnoutcementController>(() => AnnoutcementController());
  }
}
