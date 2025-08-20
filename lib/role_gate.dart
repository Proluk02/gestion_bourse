// lib/role_gate.dart

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Assurez-vous que ces fichiers existent dans le dossier 'screens/dashboards/'
import 'screens/dashboards/admin_dashboard.dart';
import 'screens/dashboards/candidat_dashboard.dart';
import 'screens/dashboards/coges_dashboard.dart';
import 'screens/dashboards/commission_dashboard.dart';

class RoleGate extends StatelessWidget {
  const RoleGate({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    // Sécurité au cas où l'utilisateur serait null
    if (user == null) {
      // Ce cas est normalement géré par AuthGate, mais c'est une sécurité supplémentaire
      return const Scaffold(
          body: Center(child: Text("Utilisateur non trouvé.")));
    }

    // On utilise un StreamBuilder pour écouter les changements de rôle en temps réel
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .snapshots(),
      builder: (context, snapshot) {
        // Pendant le chargement, on affiche un indicateur
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }

        // En cas d'erreur
        if (snapshot.hasError) {
          return Scaffold(
              body: Center(child: Text("Erreur: ${snapshot.error}")));
        }

        // Si le profil utilisateur a été supprimé de la base de données
        if (!snapshot.hasData || !snapshot.data!.exists) {
          FirebaseAuth.instance.signOut(); // On déconnecte l'utilisateur
          return const Scaffold(
              body: Center(child: Text("Profil utilisateur introuvable.")));
        }

        // On récupère les données et le rôle de manière sécurisée
        final data = snapshot.data!.data() as Map<String, dynamic>?;
        final String role =
            data?['role'] ?? 'candidat'; // 'candidat' par défaut

        // On affiche le tableau de bord correspondant au rôle
        switch (role) {
          case 'admin':
            return const AdminDashboard();
          case 'coges':
            return const CogesDashboard(); // Votre correction est ici
          case 'commission':
            return const CommissionDashboard();
          case 'candidat':
          default:
            return const CandidatDashboard();
        }
      },
    );
  }
}
