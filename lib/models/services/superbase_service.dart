import 'package:quiz_app/models/category.dart';
import 'package:quiz_app/models/question.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // Use your provided credentials
  static const supabaseUrl = 'https://piesqyrlbnitrbsjbgyd.supabase.co';
  static const supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBpZXNxeXJsYm5pdHJic2piZ3lkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc5NjM4NTgsImV4cCI6MjA3MzUzOTg1OH0.rKCednUnbza6xZ2MwxDjE5Fu3Es7rLCI503KVFIrO4k';
  static final SupabaseClient client = Supabase.instance.client;

  // Fetch categories from Supabase
  Future<List<Category>> getCategories() async {
    try {
      final response = await client.from('categories').select();

      if (response.isEmpty) return [];

      return (response as List).map((data) => Category.fromJson(data)).toList();
    } catch (e) {
      print('Error fetching categories: $e');
      return [];
    }
  }

  // Fetch questions by category from Supabase
  Future<List<Question>> getQuestionsByCategory(int categoryId) async {
    try {
      final response = await client
          .from('questions')
          .select()
          .eq('category_id', categoryId);

      if (response.isEmpty) return [];

      return (response as List).map((data) => Question.fromJson(data)).toList();
    } catch (e) {
      print('Error fetching questions: $e');
      return [];
    }
  }
}
