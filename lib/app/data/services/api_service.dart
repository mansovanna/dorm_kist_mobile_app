import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/routes/app_pages.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static ApiService get to => Get.find();

  late Dio _dio;

  final baseUrl = 'https://itdevcoding.com/api/v1';

  Future<ApiService> init() async {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        validateStatus: (status) {
          return status != null; //accept all status codes
        },
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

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
              break;

            default:
              final statusCode = error.response?.statusCode;

              if (statusCode == 401) {
                Get.offAllNamed(Routes.LOGIN);
              } else if (statusCode == 407) {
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
              }
          }

          return handler.next(error);
        },
      ),
    );
    return this;
  }

  Dio get dio => _dio;
}
