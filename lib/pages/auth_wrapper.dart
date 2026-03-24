import 'package:flutter/material.dart';
import 'package:notes_application/pages/login_page.dart';
import 'package:notes_application/pages/notes_page.dart';
import 'package:notes_application/services/auth_service.dart';
import 'package:provider/provider.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final isAuthenticated = context.watch<AuthService>().isAuthenticated;
    if (isAuthenticated) {
      return const NotesPage();
    } else {
      return const LoginPage();
    }
  }
}
