import 'package:app_school_dorm/app/data/models/building_model.dart';

class RoomModel {
  final int? id;
  final int? buildingId;
  final int? floor;
  final int? roomNumber;
  final int? maxMember;
  final BuildingModel? building;

  RoomModel({
    this.id,
    this.buildingId,
    this.floor,
    this.roomNumber,
    this.maxMember,
    this.building,
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'],
      buildingId: json['building_id'],
      floor: json['floor'],
      roomNumber: json['room_number'],
      maxMember: json['max_member'],
      building: json['building'] != null
          ? BuildingModel.fromJson(json['building'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'building_id': buildingId,
      'floor': floor,
      'room_number': roomNumber,
      'max_member': maxMember,
      'building': building?.toJson(),
    };
  }
}
