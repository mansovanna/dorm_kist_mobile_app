import 'package:get/get.dart';

class HistoryPaymentController extends GetxController {
  final isSelectIndex = 0.obs;
  final pageStatus = [
    {'name': 'ទាំងអស់', 'value': ''},
    {'name': 'កំពង់ពិនិត្យ', 'value': 'pending'},
    {'name': 'អនុម័ត', 'value': 'approved'},
    {'name': 'បដិសេធន៍', 'value': 'rejected'},
  ].obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void setModeSelect(value) {
    isSelectIndex.value = value;
  }
}
