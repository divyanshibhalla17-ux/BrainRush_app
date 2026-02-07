import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/auth_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://piesqyrlbnitrbsjbgyd.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBpZXNxeXJsYm5pdHJic2piZ3lkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc5NjM4NTgsImV4cCI6MjA3MzUzOTg1OH0.rKCednUnbza6xZ2MwxDjE5Fu3Es7rLCI503KVFIrO4k',
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz App',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: AuthScreen(),
    );
  }
}
