import 'package:flutter/material.dart';
import 'package:notes_application/models/note_database.dart';
import 'package:notes_application/pages/auth_wrapper.dart';
import 'package:notes_application/services/auth_service.dart';
import 'package:notes_application/theme/theme_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  // initialize note isar database
  WidgetsFlutterBinding.ensureInitialized();
  await NoteDatabase.initialize();
  runApp(
    MultiProvider(
      providers: [
        // Note Provider
        ChangeNotifierProvider(create: (_) => NoteDatabase()),

        // Theme Provider
        ChangeNotifierProvider(create: (_) => ThemeProvider()),

        // Auth Provider
        ChangeNotifierProvider(create: (_) => AuthService()..checkLoginState()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const AuthWrapper(),
      theme: Provider.of<ThemeProvider>(context).themeData,
    );
  }
}
