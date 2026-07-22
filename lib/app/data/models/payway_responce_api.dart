class PaywayResponseApi {
  String? message;
  Data? data;

  PaywayResponseApi({this.message, this.data});

  factory PaywayResponseApi.fromJson(Map<String, dynamic> json) {
    return PaywayResponseApi(
      message: json['message'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'data': data?.toJson()};
  }
}

class Data {
  String? amount;
  String? isCurrency;
  String? bakongName;
  String? idCard;
  String? qrString;
  String? md5;
  String? deeplink;

  Data({
    this.amount,
    this.isCurrency,
    this.bakongName,
    this.idCard,
    this.qrString,
    this.md5,
    this.deeplink,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      amount: json['amount']?.toString(),
      isCurrency: json['is_currency'],
      bakongName: json['bakong_name'],
      idCard: json['id_card'],
      qrString: json['qr_string'],
      md5: json['md5'],
      deeplink: json['deeplink'],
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
