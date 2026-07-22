import 'dart:io';
import 'package:app_school_dorm/app/data/services/api_service.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart' hide MultipartFile, FormData;

class PaymentApiProvider extends GetConnect {
  final ApiService api = ApiService.to;

  Future<dynamic> getAlls({
    String? status,
    int? perPage = 10,
    int? page = 1,
  }) async {
    try {
      final res = await api.dio.get(
        '/user/payments/history',
        queryParameters: {'status': status, 'per_page': perPage, 'page': page},
      );
      return res;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> getByID({required int id}) async {
    try {
      final res = await api.dio.get('/user/payments/$id');

      return res;
    } catch (e) {
      rethrow;
    }
  }

  // --------------
  // Block get banks
  Future<dynamic> getBanks() async {
    try {
      final res = await api.dio.get('/bank_qrs');

      return res;
    } catch (e) {
      rethrow;
    }
  }

  // ------------------------------
  Future<dynamic> manualPay({
    required String amount,
    required String currency,
    required File image,
  }) async {
    try {
      final formData = FormData.fromMap({
        'method': 'payway',
        'amount': amount,
        'is_currency': currency,
        'file': await MultipartFile.fromFile(
          image.path,
          filename: image.path.split('/').last,
        ),
      });

      final res = await api.dio.post('/user/payments/manual', data: formData);

      return res;
    } catch (e) {
      rethrow;
    }
  }

  // payway
  Future<dynamic> payway({
    required String amount,
    required String currency,
  }) async {
    return api.dio.post(
      '/user/payments/process',
      data: {'amount': amount, 'is_currency': currency},
    );
  }

  Future<dynamic> verifyTransaction({
    required String md5,
    required String amount,
  }) async {
    return await api.dio.post(
      '/user/payments/verify-transaction',
      data: {'amount': amount, 'md5': md5},
    );
  }
}
