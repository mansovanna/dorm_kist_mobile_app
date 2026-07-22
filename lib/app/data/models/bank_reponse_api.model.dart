// ignore_for_file: unnecessary_new, unnecessary_this

class BankReponseApiModel {
  String? message;
  List<Data>? data;

  BankReponseApiModel({this.message, this.data});

  BankReponseApiModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? bankName;
  String? ownerName;
  String? accountUsd;
  String? accountKhr;
  String? colorTheme;
  String? qrImage;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  String? qrImageUrl;

  Data({
    this.id,
    this.bankName,
    this.ownerName,
    this.accountUsd,
    this.accountKhr,
    this.colorTheme,
    this.qrImage,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.qrImageUrl,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bankName = json['bank_name'];
    ownerName = json['owner_name'];
    accountUsd = json['account_usd'];
    accountKhr = json['account_khr'];
    colorTheme = json['color_theme'];
    qrImage = json['qr_image'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    qrImageUrl = json['qr_image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['bank_name'] = this.bankName;
    data['owner_name'] = this.ownerName;
    data['account_usd'] = this.accountUsd;
    data['account_khr'] = this.accountKhr;
    data['color_theme'] = this.colorTheme;
    data['qr_image'] = this.qrImage;
    data['is_active'] = this.isActive;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['qr_image_url'] = this.qrImageUrl;
    return data;
  }
}
