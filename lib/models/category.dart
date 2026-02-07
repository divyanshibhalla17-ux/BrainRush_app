import 'package:flutter/material.dart';

class Category {
  final int id;
  final String name;
  final int questionCount;
  final Color colorData;
  final IconData iconData;
  final String? description; // Added description field

  Category({
    required this.id,
    required this.name,
    required this.questionCount,
    required this.colorData,
    required this.iconData,
    this.description, // Made description optional
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      questionCount: json['question_count'] ?? 0,
      colorData: _getColorFromName(json['color']) ?? Colors.deepPurple,
      iconData: _getIconFromName(json['icon']) ?? Icons.quiz,
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'question_count': questionCount,
      'description': description,
      'color': _getColorName(colorData),
      'icon': _getIconName(iconData),
    };
  }

  // Helper method to get color from string
  static Color? _getColorFromName(String? colorName) {
    switch (colorName?.toLowerCase()) {
      case 'red':
        return Colors.red;
      case 'blue':
        return Colors.blue;
      case 'green':
        return Colors.green;
      case 'orange':
        return Colors.orange;
      case 'purple':
        return Colors.purple;
      case 'teal':
        return Colors.teal;
      default:
        return Colors.deepPurple;
    }
  }

  // Helper method to get icon from string
  static IconData? _getIconFromName(String? iconName) {
    switch (iconName?.toLowerCase()) {
      case 'science':
        return Icons.science;
      case 'history':
        return Icons.history;
      case 'sports':
        return Icons.sports;
      case 'music':
        return Icons.music_note;
      case 'book':
        return Icons.book;
      case 'computer':
        return Icons.computer;
      default:
        return Icons.quiz;
    }
  }

  // Helper method to get color name from Color
  static String _getColorName(Color color) {
    if (color == Colors.red) return 'red';
    if (color == Colors.blue) return 'blue';
    if (color == Colors.green) return 'green';
    if (color == Colors.orange) return 'orange';
    if (color == Colors.purple) return 'purple';
    if (color == Colors.teal) return 'teal';
    return 'purple';
  }

  // Helper method to get icon name from IconData
  static String _getIconName(IconData icon) {
    if (icon == Icons.science) return 'science';
    if (icon == Icons.history) return 'history';
    if (icon == Icons.sports) return 'sports';
    if (icon == Icons.music_note) return 'music';
    if (icon == Icons.book) return 'book';
    if (icon == Icons.computer) return 'computer';
    return 'quiz';
  }
}
