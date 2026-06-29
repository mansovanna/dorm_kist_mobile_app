import 'package:app_school_dorm/app/data/providers/leave_request_api_provider.dart';
import 'package:get/get.dart';

import '../controllers/history_leaves_controller.dart';

class HistoryLeavesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LeaveRequestApiProvider>(() => LeaveRequestApiProvider());
    Get.lazyPut<HistoryLeavesController>(() => HistoryLeavesController());
  }
}
