import 'package:app_school_dorm/app/data/services/api_service.dart';
import 'package:dio/dio.dart';

class AuthProvider {
  final ApiService api = ApiService.to;

  Future<dynamic> login({
    required String login,
    required String password,
  }) async {
    try {
      final response = await api.dio.post(
        '/login',
        data: {'login': login, 'password': password},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> me() async {
    try {
      final res = await api.dio.get('/me');
      return res;
    } catch (e) {
      rethrow;
    }
  }

  Exception _handleError(DioException error) {
    String errorMessage = 'An error onccurred';

    if (error.response != null && error.response!.data != null) {
      try {
        if (error.response!.data is Map &&
            error.response!.data['message'] != null) {
          errorMessage == error.response!.data['message'];
        } else {
          errorMessage == error.response!.data.toString();
        }
      } catch (e) {
        errorMessage = 'Unknown error occurred';
      }
    } else {
      errorMessage = error.message ?? 'Network error occurred';
    }

    return Exception(errorMessage);
  }
}
