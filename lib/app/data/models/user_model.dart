class UserModel {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? userName;
  final String? email;
  final String? phoneNumber;
  final String? dateOfBirth;
  final String? gender;
  final String? profilePhotoUrl;
  final String? bio;
  final Info? info;

  UserModel({
    this.id,
    this.firstName,
    this.lastName,
    this.userName,
    this.phoneNumber,
    this.gender,
    this.email,
    this.dateOfBirth,
    this.profilePhotoUrl,
    this.bio,
    this.info,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      userName: json['user_name'],
      email: json['email'],
      phoneNumber: json['phone_number'],
      gender: json['gender'],
      profilePhotoUrl: json['profile_photo_url'],
      dateOfBirth: json['info']?['date_of_birth'],
      bio: json['bio'],
      info: json['info'] != null ? Info.fromJson(json['info']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'user_name': userName,
      'email': email,
      'phone_number': phoneNumber,
      'gender': gender,
      'profile_photo_url': profilePhotoUrl,
      'date_of_birth': dateOfBirth,
      'bio': bio,
      'info': info?.toJson(),
    };
  }
}

class Info {
  final int? id;
  final int? userId;
  final String? idCard;
  final String? phoneParent;
  final String? dateOfBirth;
  final String? major;
  final String? level;
  final String? year;
  final String? address;
  final String? createdAt;
  final String? updatedAt;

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

  factory Info.fromJson(Map<String, dynamic> json) {
    return Info(
      id: json['id'],
      userId: json['user_id'],
      idCard: json['id_card'],
      phoneParent: json['phone_parent'],
      dateOfBirth: json['date_of_birth'],
      major: json['major'],
      level: json['level'],
      year: json['year'],
      address: json['address'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'id_card': idCard,
      'phone_parent': phoneParent,
      'date_of_birth': dateOfBirth,
      'major': major,
      'level': level,
      'year': year,
      'address': address,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
