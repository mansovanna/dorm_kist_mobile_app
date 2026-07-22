// ignore_for_file: unnecessary_new, unnecessary_this

class PaymentDetailModel {
  String? message;
  Data? data;

  PaymentDetailModel({this.message, this.data});

  PaymentDetailModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  int? userId;
  String? method;
  String? isCurrency;
  String? amount;
  String? status;
  String? md5;
  String? proofImage;
  String? approvedBy;
  String? approvedAt;
  String? createdAt;
  String? updatedAt;
  String? imageUrl;
  User? user;

  Data({
    this.id,
    this.userId,
    this.method,
    this.isCurrency,
    this.amount,
    this.status,
    this.md5,
    this.proofImage,
    this.approvedBy,
    this.approvedAt,
    this.createdAt,
    this.updatedAt,
    this.imageUrl,
    this.user,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    method = json['method'];
    isCurrency = json['is_currency'];
    amount = json['amount'];
    status = json['status'];
    md5 = json['md5'];
    proofImage = json['proof_image'];
    approvedBy = json['approved_by'];
    approvedAt = json['approved_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    imageUrl = json['image_url'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['method'] = this.method;
    data['is_currency'] = this.isCurrency;
    data['amount'] = this.amount;
    data['status'] = this.status;
    data['md5'] = this.md5;
    data['proof_image'] = this.proofImage;
    data['approved_by'] = this.approvedBy;
    data['approved_at'] = this.approvedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['image_url'] = this.imageUrl;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? firstName;
  String? lastName;
  String? userName;
  String? email;
  String? phoneNumber;
  String? role;
  String? gender;
  String? status;
  String? bio;
  String? profilePhotoPath;
  String? createdAt;
  String? updatedAt;
  String? profilePhotoUrl;
  Info? info;

  User({
    this.id,
    this.firstName,
    this.lastName,
    this.userName,
    this.email,
    this.phoneNumber,
    this.role,
    this.gender,
    this.status,
    this.bio,
    this.profilePhotoPath,
    this.createdAt,
    this.updatedAt,
    this.profilePhotoUrl,
    this.info,
  });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    userName = json['user_name'];
    email = json['email'];
    phoneNumber = json['phone_number'];
    role = json['role'];
    gender = json['gender'];
    status = json['status'];
    bio = json['bio'];
    profilePhotoPath = json['profile_photo_path'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    profilePhotoUrl = json['profile_photo_url'];
    info = json['info'] != null ? new Info.fromJson(json['info']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['user_name'] = this.userName;
    data['email'] = this.email;
    data['phone_number'] = this.phoneNumber;
    data['role'] = this.role;
    data['gender'] = this.gender;
    data['status'] = this.status;
    data['bio'] = this.bio;
    data['profile_photo_path'] = this.profilePhotoPath;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['profile_photo_url'] = this.profilePhotoUrl;
    if (this.info != null) {
      data['info'] = this.info!.toJson();
    }
    return data;
  }
}

class Info {
  int? id;
  int? userId;
  String? idCard;
  String? phoneParent;
  String? dateOfBirth;
  String? major;
  String? level;
  String? year;
  String? address;
  String? createdAt;
  String? updatedAt;

  Info({
    this.id,
    this.userId,
    this.idCard,
    this.phoneParent,
    this.dateOfBirth,
    this.major,
    this.level,
    this.year,
    this.address,
    this.createdAt,
    this.updatedAt,
  });

  Info.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    idCard = json['id_card'];
    phoneParent = json['phone_parent'];
    dateOfBirth = json['date_of_birth'];
    major = json['major'];
    level = json['level'];
    year = json['year'];
    address = json['address'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['id_card'] = this.idCard;
    data['phone_parent'] = this.phoneParent;
    data['date_of_birth'] = this.dateOfBirth;
    data['major'] = this.major;
    data['level'] = this.level;
    data['year'] = this.year;
    data['address'] = this.address;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
