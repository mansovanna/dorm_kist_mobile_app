import 'dart:io';

import 'package:app_school_dorm/app/data/services/api_service.dart';
import 'package:dio/dio.dart';

class UserInfoProvider {
  final ApiService api = ApiService.to;

  Future updateProfileInfo({
    File? image,
    required String firstName,
    required String lastName,
    required String userName,
    String? email,
    required String phoneNumber,
    required String gender,
    String? bio,
    required String idCard,
    required String phoneParent,
    required String dateOfBirth,
    required String major,
    required String level,
    required String year,
    required String address,
    ProgressCallback? progress,
  }) async {
    final Map<String, dynamic> data = {
      'first_name': firstName,
      'last_name': lastName,
      'user_name': userName,
      'email': email ?? '',
      'phone_number': phoneNumber,
      'gender': gender,
      'bio': bio ?? '',
      'id_card': idCard,
      'phone_parent': phoneParent,
      'date_of_birth': dateOfBirth,
      'major': major,
      'level': level,
      'year': year,
      'address': address,
    };

    if (image != null) {
      data['profile_photo_path'] = await MultipartFile.fromFile(
        image.path,
        filename: image.path.split('/').last,
      );
    }

    final formData = FormData.fromMap(data);

    return await api.dio.post(
      '/user/profile-info-update',
      data: formData,
      // queryParameters: {'_method': 'PUT'},
      onSendProgress: progress,
    );
  }
}
