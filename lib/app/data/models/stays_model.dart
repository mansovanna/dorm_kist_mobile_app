import 'package:app_school_dorm/app/data/models/room_model.dart';
import 'package:app_school_dorm/app/data/models/user_model.dart';

class StayModel {
  final int? id;
  final int? userId;
  final int? roomId;
  final String? startDate;
  final String? endDate;
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final RoomModel? room;
  final UserModel? user;

  StayModel({
    this.id,
    this.userId,
    this.roomId,
    this.startDate,
    this.endDate,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.room,
    this.user,
  });

  factory StayModel.fromJson(Map<String, dynamic> json) {
    return StayModel(
      id: json['id'],
      userId: json['user_id'],
      roomId: json['room_id'],
      startDate: json['start_date'],
      endDate: json['end_date'],
      status: json['status'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      room: json['room'] != null ? RoomModel.fromJson(json['room']) : null,
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'room_id': roomId,
      'start_date': startDate,
      'end_date': endDate,
      'status': status,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'room': room?.toJson(),
      'user': user?.toJson(),
    };
  }
}
