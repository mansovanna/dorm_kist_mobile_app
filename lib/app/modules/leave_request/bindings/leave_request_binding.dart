import 'package:app_school_dorm/app/data/providers/leave_request_api_provider.dart';
import 'package:get/get.dart';

import '../controllers/leave_request_controller.dart';

class LeaveRequestBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LeaveRequestApiProvider>(() => LeaveRequestApiProvider());
    Get.lazyPut<LeaveRequestController>(() => LeaveRequestController());
  }
}
