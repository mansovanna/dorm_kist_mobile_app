class BankResponseModel {
  final String message;
  final List<BankModel> data;

  BankResponseModel({required this.message, required this.data});

  factory BankResponseModel.fromJson(Map<String, dynamic> json) {
    return BankResponseModel(
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => BankModel.fromJson(e))
          .toList(),
    );
  }
}

class BankModel {
  final int id;
  final String bankName;
  final String ownerName;
  final String accountUsd;
  final String accountKhr;
  final String colorTheme;
  final String qrImage;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String qrImageUrl;

  BankModel({
    required this.id,
    required this.bankName,
    required this.ownerName,
    required this.accountUsd,
    required this.accountKhr,
    required this.colorTheme,
    required this.qrImage,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    required this.qrImageUrl,
  });

  factory BankModel.fromJson(Map<String, dynamic> json) {
    return BankModel(
      id: json['id'] ?? 0,
      bankName: json['bank_name'] ?? '',
      ownerName: json['owner_name'] ?? '',
      accountUsd: json['account_usd'] ?? '',
      accountKhr: json['account_khr'] ?? '',
      colorTheme: json['color_theme'] ?? '',
      qrImage: json['qr_image'] ?? '',
      isActive: json['is_active'] ?? 0,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      qrImageUrl: json['qr_image_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bank_name': bankName,
      'owner_name': ownerName,
      'account_usd': accountUsd,
      'account_khr': accountKhr,
      'color_theme': colorTheme,
      'qr_image': qrImage,
      'is_active': isActive,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'qr_image_url': qrImageUrl,
    };
  }
}
