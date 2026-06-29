// ignore_for_file: unnecessary_this, unnecessary_new

class AnnouncementResponseModel {
  String? message;
  Data? data;

  AnnouncementResponseModel({this.message, this.data});

  AnnouncementResponseModel.fromJson(Map<String, dynamic> json) {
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
  String? title;
  String? description;
  String? status;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  List<Files>? files;

  Data({
    this.id,
    this.title,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.files,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    if (json['files'] != null) {
      files = <Files>[];
      json['files'].forEach((v) {
        files!.add(new Files.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    if (this.files != null) {
      data['files'] = this.files!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Files {
  int? id;
  int? announcementId;
  String? filePath;
  String? fileName;
  String? fileType;
  String? type;
  int? fileSize;
  int? isPrimary;
  String? createdAt;
  String? updatedAt;
  String? fileUrl;
  String? fileSizeFormatted;

  Files({
    this.id,
    this.announcementId,
    this.filePath,
    this.fileName,
    this.fileType,
    this.type,
    this.fileSize,
    this.isPrimary,
    this.createdAt,
    this.updatedAt,
    this.fileUrl,
    this.fileSizeFormatted,
  });

  Files.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    announcementId = json['announcement_id'];
    filePath = json['file_path'];
    fileName = json['file_name'];
    fileType = json['file_type'];
    type = json['type'];
    fileSize = json['file_size'];
    isPrimary = json['is_primary'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    fileUrl = json['file_url'];
    fileSizeFormatted = json['file_size_formatted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['announcement_id'] = this.announcementId;
    data['file_path'] = this.filePath;
    data['file_name'] = this.fileName;
    data['file_type'] = this.fileType;
    data['type'] = this.type;
    data['file_size'] = this.fileSize;
    data['is_primary'] = this.isPrimary;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['file_url'] = this.fileUrl;
    data['file_size_formatted'] = this.fileSizeFormatted;
    return data;
  }
}
