// ignore_for_file: prefer_collection_literals, unnecessary_new, unnecessary_this

import 'package:app_school_dorm/app/data/models/user_model.dart';

class LoginResponse {
  String? message;
  String? type;
  UserModel? data;
  String? accessToken;
  String? tokenType;

  LoginResponse({
    this.message,
    this.type,
    this.data,
    this.accessToken,
    this.tokenType,
  });

  LoginResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    type = json['type'];
    data = json['data'] != null ? new UserModel.fromJson(json['data']) : null;
    accessToken = json['access_token'];
    tokenType = json['token_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['type'] = this.type;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['access_token'] = this.accessToken;
    data['token_type'] = this.tokenType;
    return data;
  }
}
