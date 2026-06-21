import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://thmltjtfbhfcoedxykmj.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRobWx0anRmYmhmY29lZHh5a21qIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODIwMDIzMjYsImV4cCI6MjA5NzU3ODMyNn0.FoNUdvAoS25U2fsPwXjfz-LTTk0kLOCR57D24yyvQHo',
  );

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}