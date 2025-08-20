// lib/screens/scholarship_list_screen.dart

import 'package:flutter/material.dart';
// TODO: Importer la page de détails quand elle sera créée
// import 'scholarship_detail_screen.dart';

// Étape 1 : Créer un modèle de données simple pour représenter une bourse
class Scholarship {
  final String id;
  final String title;
  final String sponsor; // Le sponsor ou l'organisme qui offre la bourse
  final String description;

  const Scholarship({
    required this.id,
    required this.title,
    required this.sponsor,
    required this.description,
  });
}

// Étape 2 : Créer la vue (l'écran) qui affichera la liste des bourses
class ScholarshipListScreen extends StatefulWidget {
  const ScholarshipListScreen({super.key});

  @override
  State<ScholarshipListScreen> createState() => _ScholarshipListScreenState();
}

class _ScholarshipListScreenState extends State<ScholarshipListScreen> {
  // Liste de données factices pour simuler ce qui viendrait d'une base de données
  // Dans une vraie application, ces données seraient chargées depuis une API
  final List<Scholarship> _scholarships = [
    Scholarship(
      id: '1',
      title: 'Bourse d\'Excellence Académique',
      sponsor: 'Fondation UNIKAM',
      description: 'Destinée aux étudiants ayant des résultats exceptionnels.',
    ),
    Scholarship(
      id: '2',
      title: 'Bourse de Mobilité Internationale',
      sponsor: 'Ministère de l\'Enseignement Supérieur',
      description:
          'Pour les étudiants souhaitant étudier un semestre à l\'étranger.',
    ),
    Scholarship(
      id: '3',
      title: 'Bourse d\'Inclusion Sociale',
      sponsor: 'Association "Égalité des Chances"',
      description:
          'Aide financière pour les étudiants issus de milieux modestes.',
    ),
    Scholarship(
      id: '4',
      title: 'Bourse de Recherche en Technologie',
      sponsor: 'Entreprise TechInnov',
      description:
          'Soutien pour les projets de fin d\'études dans le domaine de l\'IA.',
    ),
    Scholarship(
      id: '5',
      title: 'Bourse Sport-Études',
      sponsor: 'Fédération Sportive Universitaire',
      description:
          'Pour les athlètes de haut niveau poursuivant des études supérieures.',
    ),
  ];

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Simuler un chargement de données réseau
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        // S'assurer que le widget est toujours dans l'arbre
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bourses Disponibles')),
      // Afficher un indicateur de chargement ou la liste
      body:
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                itemCount: _scholarships.length,
                itemBuilder: (context, index) {
                  final scholarship = _scholarships[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    elevation: 3.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      title: Text(
                        scholarship.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text('Offerte par : ${scholarship.sponsor}'),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        // TODO: Naviguer vers l'écran de détails de la bourse
                        // Navigator.of(context).push(
                        //   MaterialPageRoute(
                        //     builder: (context) => ScholarshipDetailScreen(scholarship: scholarship),
                        //   ),
                        // );
                        print(
                          'Affichage des détails pour : ${scholarship.title}',
                        );
                      },
                    ),
                  );
                },
              ),
    );
  }
}
