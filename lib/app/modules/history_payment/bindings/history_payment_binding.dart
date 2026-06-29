import 'package:get/get.dart';

import '../controllers/history_payment_controller.dart';

class HistoryPaymentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HistoryPaymentController>(
      () => HistoryPaymentController(),
    );
  }
}
