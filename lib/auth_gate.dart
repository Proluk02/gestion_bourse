// lib/auth_gate.dart

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'role_gate.dart'; // <-- MODIFIÉ
import 'screens/login_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          // Si l'utilisateur est connecté, on le dirige vers le RoleGate
          return const RoleGate(); // <-- MODIFIÉ
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
