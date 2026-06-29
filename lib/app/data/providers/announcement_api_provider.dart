import 'package:app_school_dorm/app/data/services/api_service.dart';

class AnnouncementApiProvider {
  final ApiService api = ApiService.to;

  Future<dynamic> getOnlyAnnount() async {
    try {
      final res = await api.dio.get('/announcement-only');
      return res;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> getAllAnnount({
    String? search,
    int? perPage = 10,
    int? page = 1,
  }) async {
    try {
      final res = await api.dio.get(
        '/user/announcements',
        queryParameters: {'search': search, 'per_page': perPage, 'page': page},
      );
      return res;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> getAnnountByID({required int id}) async {
    try {
      final res = await api.dio.get('/user/announcements/$id');
      return res;
    } catch (e) {
      rethrow;
    }
  }
}
