import 'package:app_school_dorm/app/data/services/api_service.dart';

class StaffApiProvider {
  final ApiService api = ApiService.to;

  Future<dynamic> getStaffAll() async {
    try {
      final response = await api.dio.get('/staffs');
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
