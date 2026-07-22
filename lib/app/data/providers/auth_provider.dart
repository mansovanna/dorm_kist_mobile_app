import 'dart:io';

import 'package:app_school_dorm/app/data/services/api_service.dart';
import 'package:dio/dio.dart';

class AuthProvider {
  final ApiService api = ApiService.to;

  Future register({
    required String firstName,
    required String lastName,
    required String userName,
    required String idCard,
    required String phoneNumber,
    required String phoneParent,
    required String dateOfBirth,
    required String gender,
    required String address,
    required String level,
    required String year,
    required String major,
    required String password,
    required String passwordConfirmation,
    required File image,
  }) async {
    FormData formData = FormData.fromMap({
      'first_name': firstName,
      'last_name': lastName,
      'user_name': userName,
      'id_card': idCard,
      'phone_number': phoneNumber,
      'phone_parent': phoneParent,
      'date_of_birth': dateOfBirth,
      'gender': gender,
      'address': address,
      'level': level,
      'year': year,
      'major': major,
      'password': password,
      'password_confirmation': passwordConfirmation,

      'file': await MultipartFile.fromFile(
        image.path,
        filename: image.path.split('/').last,
      ),
    });

    return await api.dio.post(
      '/register',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
  }

  //  -------------------------------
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

  Future<dynamic> changePassword({
    required String newPassword,
    required String oldPassword,
  }) async {
    return await api.dio.post(
      '/user/profile-info-change-password',
      data: {'new_password': newPassword, 'old_password': oldPassword},
    );
  }

  Future<dynamic> logout() async {
    return await api.dio.delete('/logout');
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
