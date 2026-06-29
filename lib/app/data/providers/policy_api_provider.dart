import 'package:app_school_dorm/app/data/services/api_service.dart';

class PolicyApiProvider {
  //-------------------------------------
  final ApiService api = ApiService.to;

  Future<dynamic> getData({
    String? search,
    int perPage = 10,
    int page = 1,
  }) async {
    try {
      final res = await api.dio.get(
        '/policy-list-only',
        queryParameters: {'search': search, 'per_page': perPage, 'page': page},
      );

      return res;
    } catch (e) {
      rethrow;
    }
  }
}
