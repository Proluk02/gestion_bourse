// lib/screens/dashboards/admin_dashboard.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  // Liste des rôles possibles pour la modification
  final List<String> _roles = ['candidat', 'coges', 'commission', 'admin'];

  // Fonction pour afficher la boîte de dialogue de modification du rôle
  Future<void> _showChangeRoleDialog(DocumentSnapshot userDoc) async {
    String currentRole = userDoc['role'];
    final String userId = userDoc.id;

    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        // StatefulBuilder est utilisé pour que la boîte de dialogue puisse avoir son propre état
        // et mettre à jour le dropdown sans reconstruire tout l'écran.
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Modifier le rôle'),
              content: SingleChildScrollView(
                child: ListBody(
                  children: <Widget>[
                    Text('Utilisateur: ${userDoc['email']}'),
                    const SizedBox(height: 20),
                    DropdownButton<String>(
                      value: currentRole,
                      isExpanded: true,
                      items:
                          _roles.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            currentRole = newValue;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: <Widget>[
                TextButton(
                  child: const Text('Annuler'),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                ElevatedButton(
                  child: const Text('Confirmer'),
                  onPressed: () {
                    // Mettre à jour le rôle dans Firestore
                    FirebaseFirestore.instance
                        .collection('users')
                        .doc(userId)
                        .update({'role': currentRole});
                    Navigator.of(context).pop();
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tableau de Bord Admin"),
        actions: [
          IconButton(
            tooltip: 'Se déconnecter',
            onPressed: () => FirebaseAuth.instance.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        // On écoute le flux de la collection 'users'
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (context, snapshot) {
          // Pendant le chargement, on affiche un spinner
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // En cas d'erreur
          if (snapshot.hasError) {
            return const Center(child: Text('Une erreur est survenue.'));
          }

          // Si il n'y a pas d'utilisateurs
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Aucun utilisateur trouvé.'));
          }

          // La liste des documents (utilisateurs)
          final users = snapshot.data!.docs;

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final userDoc = users[index];
              final userEmail = userDoc['email'] as String;
              final userRole = userDoc['role'] as String;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(userEmail),
                  subtitle: Text('Rôle: $userRole',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor)),
                  trailing: const Icon(Icons.edit),
                  onTap: () {
                    _showChangeRoleDialog(userDoc);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
