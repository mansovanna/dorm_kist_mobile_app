// ignore_for_file: unnecessary_this

class LeaveResponseModel {
  String? message;
  Data? data;

  LeaveResponseModel({this.message, this.data});

  factory LeaveResponseModel.fromJson(Map<String, dynamic> json) {
    return LeaveResponseModel(
      message: json['message'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'data': data?.toJson()};
  }
}

class Data {
  int? currentPage;
  List<LeaveResponse>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  String? prevPageUrl;
  int? to;
  int? total;

  Data({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      currentPage: json['current_page'],
      data: json['data'] != null
          ? (json['data'] as List)
                .map((e) => LeaveResponse.fromJson(e))
                .toList()
          : [],
      firstPageUrl: json['first_page_url'],
      from: json['from'],
      lastPage: json['last_page'],
      lastPageUrl: json['last_page_url'],
      links: json['links'] != null
          ? (json['links'] as List).map((e) => Links.fromJson(e)).toList()
          : [],
      nextPageUrl: json['next_page_url'],
      path: json['path'],
      perPage: json['per_page'],
      prevPageUrl: json['prev_page_url'],
      to: json['to'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'data': data?.map((e) => e.toJson()).toList(),
      'first_page_url': firstPageUrl,
      'from': from,
      'last_page': lastPage,
      'last_page_url': lastPageUrl,
      'links': links?.map((e) => e.toJson()).toList(),
      'next_page_url': nextPageUrl,
      'path': path,
      'per_page': perPage,
      'prev_page_url': prevPageUrl,
      'to': to,
      'total': total,
    };
  }
}

class LeaveResponse {
  int? id;
  int? userId;
  String? reason;
  String? startDate;
  String? endDate;
  int get totalDays {
    if (startDate == null || endDate == null) return 0;

    final start = DateTime.parse(startDate!);
    final end = DateTime.parse(endDate!);

    return end.difference(start).inDays + 1;
  }

  String? approvedBy;
  String? description;
  String? status;
  String? createdAt;
  String? updatedAt;
  User? user;

  LeaveResponse({
    this.id,
    this.userId,
    this.reason,
    this.startDate,
    this.endDate,
    this.approvedBy,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.user,
  });

  factory LeaveResponse.fromJson(Map<String, dynamic> json) {
    return LeaveResponse(
      id: json['id'],
      userId: json['user_id'],
      reason: json['reason'],
      startDate: json['start_date'],
      endDate: json['end_date'],
      approvedBy: json['approved_by'],
      description: json['description'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'reason': reason,
      'start_date': startDate,
      'end_date': endDate,
      'approved_by': approvedBy,
      'description': description,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'user': user?.toJson(),
    };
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

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      userName: json['user_name'],
      email: json['email'],
      phoneNumber: json['phone_number'],
      role: json['role'],
      gender: json['gender'],
      status: json['status'],
      bio: json['bio'],
      profilePhotoPath: json['profile_photo_path'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      profilePhotoUrl: json['profile_photo_url'],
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
      'role': role,
      'gender': gender,
      'status': status,
      'bio': bio,
      'profile_photo_path': profilePhotoPath,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'profile_photo_url': profilePhotoUrl,
      'info': info?.toJson(),
    };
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

class Links {
  String? url;
  String? label;
  int? page;
  bool? active;

  Links({this.url, this.label, this.page, this.active});

  factory Links.fromJson(Map<String, dynamic> json) {
    return Links(
      url: json['url'],
      label: json['label'],
      page: json['page'],
      active: json['active'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'url': url, 'label': label, 'page': page, 'active': active};
  }
}
