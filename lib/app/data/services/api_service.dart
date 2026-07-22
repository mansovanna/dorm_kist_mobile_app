import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static ApiService get to => Get.find();

  late Dio _dio;

  final String baseUrl = 'https://itdevcoding.com/api/v1';

  Future init() async {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        validateStatus: (status) => status != null && status < 500,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    // 🔐 Interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('token');

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          return handler.next(options);
        },

        onError: (error, handler) {
          final statusCode = error.response?.statusCode;

          switch (error.type) {
            case DioExceptionType.connectionTimeout:
              Get.snackbar(
                'Error',
                'Connection Timeout',
                backgroundColor: AppColors.danger,
                colorText: Colors.white,
              );
              break;

            case DioExceptionType.receiveTimeout:
              Get.snackbar(
                'Error',
                'Receive Timeout',
                backgroundColor: AppColors.danger,
                colorText: Colors.white,
              );
              break;

            case DioExceptionType.connectionError:
              Get.snackbar(
                'Error',
                'សូមពិនិត្យ Internet របស់អ្នក',
                backgroundColor: AppColors.danger,
                colorText: Colors.white,
              );
              Get.offAllNamed(Routes.CONNECTION_INTERNET);
              break;

            default:
              if (statusCode == 401) {
                Get.offAllNamed(Routes.LOGIN);
              } else if (statusCode == 405) {
                Get.snackbar(
                  'Error',
                  'Method មិនត្រឹមត្រូវ (405)',
                  backgroundColor: AppColors.danger,
                  colorText: Colors.white,
                );
              } else if (statusCode == 500) {
                Get.snackbar(
                  'Error',
                  'Server មានបញ្ហា (500)',
                  backgroundColor: AppColors.danger,
                  colorText: Colors.white,
                );
                Get.offNamed(Routes.SERVER);
              }
          }

          return handler.next(error);
        },
      ),
    );
  }

  // 🌐 GET Dio instance
  Dio get dio => _dio;

  // 🔍 Server health check
  Future<bool> checkServerConnection() async {
    try {
      final res = await _dio.get('/health');

      return res.statusCode == 200;
    } catch (e) {
      debugPrint("Server check error: $e");
      return false;
    }
  }
}
