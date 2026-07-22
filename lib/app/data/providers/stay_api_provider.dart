import 'package:app_school_dorm/app/data/services/api_service.dart';

class StayApiProvider {
  final ApiService api = ApiService.to;

  Future<dynamic> getStay({int? perPage = 25, int? page = 1}) async {
    try {
      final res = await api.dio.get(
        '/user/stays-students',
        queryParameters: {'per_page': perPage, 'page': page},
      );
      return res;
    } catch (e) {
      rethrow;
    }
  }
}
