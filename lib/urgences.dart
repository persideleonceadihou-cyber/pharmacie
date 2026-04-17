import 'package:flutter/material.dart';

class Urgences extends StatefulWidget {
  const Urgences({super.key});

  @override
  State<Urgences> createState() => _UrgencesState();
}

class _UrgencesState extends State<Urgences> {
  final List<Map<String, dynamic>> urgences = [
    {
      'nom': ' Saint Joseph',
      'ville': 'Cotonou',
      'localisation': 'Zone 1',
      'disponible': true,
    },
    {
      'nom': 'Hôpital Central',
      'ville': 'Cotonou',
      'localisation': 'Zone 3',
      'disponible': false,
    },
    {
      'nom': ' Clinique Nord',
      'ville': 'Porto-Novo',
      'localisation': 'Centre-ville',
      'disponible': true,
    },
    {
      'nom': ' Clinique Sud',
      'ville': 'Abomey-Calavi',
      'localisation': 'Quartier A',
      'disponible': false,
    },
    {
      'nom': ' Pharmacie Express',
      'ville': 'Cotonou',
      'localisation': 'Zone 2',
      'disponible': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Liste des urgences")),
      body: ListView.builder(
        itemCount: urgences.length,
        itemBuilder: (context, index) {
          final urgence = urgences[index];
          return UrgenceItem(
            nom: urgence['nom'],
            ville: urgence['ville'],
            localisation: urgence['localisation'],
            disponible: urgence['disponible'],
          );
        },
      ),
    );
  }
}

class UrgenceItem extends StatelessWidget {
  final String nom;
  final String ville;
  final String localisation;
  final bool disponible;

  const UrgenceItem({
    super.key,
    required this.nom,
    required this.ville,
    required this.localisation,
    required this.disponible,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: ListTile(
        title: Text(nom, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(ville),
            Row(
              children: [
                const Icon(Icons.directions, size: 16, color: Colors.blue),
                const SizedBox(width: 6),
                TextButton(
                  onPressed: () {
                    // Ici, vous pouvez ouvrir une carte ou lancer l'itinéraire
                  },
                  child: const Text('Voir l itinéraire'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              disponible ? 'Disponible' : 'Non disponible',
              style: TextStyle(
                color: disponible ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
