class BuildingModel {
  final int? id;
  final String? name;
  final String? gender;

  BuildingModel({this.id, this.name, this.gender});

  factory BuildingModel.fromJson(Map<String, dynamic> json) {
    return BuildingModel(
      id: json['id'],
      name: json['name'],
      gender: json['gender'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'gender': gender};
  }
}
