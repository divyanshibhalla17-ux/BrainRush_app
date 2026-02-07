import 'package:flutter/material.dart';
import '../models/category.dart';

class QuizScreen extends StatelessWidget {
  final Category category;
  QuizScreen({required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: Center(child: Text("Quiz for ${category.name} coming soon!")),
    );
  }
}
