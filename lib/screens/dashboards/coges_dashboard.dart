// lib/screens/dashboards/coges_dashboard.dart

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CogesDashboard extends StatelessWidget {
  const CogesDashboard({super.key});

  // Fonction qui sera appelée pour afficher le formulaire de création
  void _lancerNouvelAppel(BuildContext context) {
    // Pour l'instant, on affiche juste une boîte de dialogue
    // Plus tard, on naviguera vers un nouvel écran avec un formulaire complet
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Nouvel Appel à Candidature"),
        content: const Text(
            "Ici, nous afficherons un formulaire pour créer une nouvelle offre de bourse."),
        actions: <Widget>[
          TextButton(
            child: const Text("OK"),
            onPressed: () {
              Navigator.of(ctx).pop();
            },
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Espace COGES"),
        actions: [
          IconButton(
            tooltip: 'Se déconnecter',
            onPressed: () => FirebaseAuth.instance.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: const Center(
        // Plus tard, nous afficherons ici la liste des appels déjà lancés
        child: Text("Liste des appels à candidatures..."),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _lancerNouvelAppel(context),
        label: const Text("Lancer un appel"),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
