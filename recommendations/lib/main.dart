import 'package:flutter/material.dart';
import 'package:recommendations/pages/home_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
      url: 'https://teezdvtsusothcidwfpk.supabase.co',
      anonKey:
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRlZXpkdnRzdXNvdGhjaWR3ZnBrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQxNTcxNTAsImV4cCI6MjA2OTczMzE1MH0.zKpDLljZ2ZG7QyoK9Fu2yPkeh8Fck6EYc5a3h05Mt8c');
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomePage());
  }
}
