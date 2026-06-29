import 'package:flutter/material.dart';

class BottomNavigationModel {
  final String title;
  final NavIconModel icons;

  BottomNavigationModel({required this.title, required this.icons});

  factory BottomNavigationModel.fromMap(Map<String, dynamic> map) {
    return BottomNavigationModel(
      title: map['title'] ?? '',
      icons: NavIconModel.fromMap(map['icons']),
    );
  }

  Map<String, dynamic> toMap() {
    return {'title': title, 'icons': icons.toMap()};
  }
}

class NavIconModel {
  final Widget outline;
  final Widget filled;

  NavIconModel({required this.outline, required this.filled});

  factory NavIconModel.fromMap(Map<String, dynamic> map) {
    return NavIconModel(
      outline: map['outline'] ?? '',
      filled: map['filled'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'outline': outline, 'filled': filled};
  }
}
