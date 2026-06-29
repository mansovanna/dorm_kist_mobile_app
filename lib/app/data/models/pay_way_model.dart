class PaywayModel {
  final String amount;
  final String isCurrency;
  final String bakongName;
  final String idCard;
  final String qrString;
  final String md5;
  final String deeplink;

  PaywayModel({
    required this.amount,
    required this.isCurrency,
    required this.bakongName,
    required this.idCard,
    required this.qrString,
    required this.md5,
    required this.deeplink,
  });

  factory PaywayModel.fromJson(Map<String, dynamic> json) {
    return PaywayModel(
      amount: json['amount'] ?? '',
      isCurrency: json['is_currency'] ?? '',
      bakongName: json['bakong_name'] ?? '',
      idCard: json['id_card'] ?? '',
      qrString: json['qr_string'] ?? '',
      md5: json['md5'] ?? '',
      deeplink: json['deeplink'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'is_currency': isCurrency,
      'bakong_name': bakongName,
      'id_card': idCard,
      'qr_string': qrString,
      'md5': md5,
      'deeplink': deeplink,
    };
  }
}
