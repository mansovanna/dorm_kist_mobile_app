import 'package:app_school_dorm/app/data/providers/payment_api_provider.dart';
import 'package:get/get.dart';

import '../controllers/payment_controller.dart';

class PaymentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentApiProvider>(() => PaymentApiProvider());
    Get.lazyPut<PaymentController>(() => PaymentController());
  }
}
