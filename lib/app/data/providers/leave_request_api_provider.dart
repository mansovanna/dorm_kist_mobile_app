import 'package:app_school_dorm/app/data/services/api_service.dart';

class LeaveRequestApiProvider {
  final ApiService api = ApiService.to;

  Future<dynamic> getLeaves({
    required String? status,
    int? perPage = 10,
    int? page = 1,
  }) async {
    try {
      final res = await api.dio.get(
        '/user/leave',
        queryParameters: {'status': status, 'per_page': perPage, 'page': page},
      );
      return res;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> requestLeave({
    required String startDate,
    required String endDate,
    required String reason,
  }) async {
    try {
      final res = await api.dio.post(
        '/user/leave',
        data: {'start_date': startDate, 'end_date': endDate, 'reason': reason},
      );

      return res;
    } catch (e) {
      rethrow;
    }
  }
}
