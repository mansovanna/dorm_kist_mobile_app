import 'package:app_school_dorm/app/data/providers/announcement_api_provider.dart';
import 'package:get/get.dart';

import '../controllers/announcement_detail_controller.dart';

class AnnouncementDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AnnouncementApiProvider>(() => AnnouncementApiProvider());
    Get.lazyPut<AnnouncementDetailController>(
      () => AnnouncementDetailController(),
    );
  }
}
