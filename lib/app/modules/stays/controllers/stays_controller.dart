import 'package:app_school_dorm/app/data/models/stays_model.dart';
import 'package:get/get.dart';

class StaysController extends GetxController {
  final stays = <StayModel>[
    StayModel.fromJson({
      "id": 1,
      "user_id": 4,
      "room_id": 1,
      "start_date": "2026-06-14",
      "end_date": null,
      "status": "active",
      "room": {
        "id": 1,
        "room_number": 1,
        "building": {"id": 2, "name": "NT-02"},
      },
      "user": {"id": 4, "user_name": "Ah Mi", "phone_number": "0969009524"},
    }),
    StayModel.fromJson({
      "id": 2,
      "user_id": 4,
      "room_id": 1,
      "start_date": "2026-06-14",
      "end_date": null,
      "status": "active",
      "room": {
        "id": 1,
        "room_number": 1,
        "building": {"id": 2, "name": "NT-01"},
      },
      "user": {"id": 4, "user_name": "Ah Mi", "phone_number": "0969009524"},
    }),
  ].obs;
  final count = 0.obs;
  @override
  void onInit() {
    print("Stay Page");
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

  void increment() => count.value++;
}
