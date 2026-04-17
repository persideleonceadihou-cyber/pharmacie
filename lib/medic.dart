import 'package:flutter/material.dart';

class Medic extends StatefulWidget {
  const Medic({super.key});

  @override
  State<Medic> createState() => _MedicState();
}

class _MedicState extends State<Medic> {
  final List<Map<String, String>> medicaments = [
    {
      'nom': 'Paracétamol',
      'prix': '500 FCFA',
      'pharmacie': 'Pharmacie Concorde',
    },
    {'nom': 'Ibuprofène', 'prix': '750 FCFA', 'pharmacie': 'Pharmacie Shillo'},
    {
      'nom': 'Aspirine',
      'prix': '300 FCFA',
      'pharmacie': 'Pharmacie Camp-Guezo',
    },
    {
      'nom': 'Amoxicilline',
      'prix': '1200 FCFA',
      'pharmacie': 'Pharmacie Concorde',
    },
    {'nom': 'Vitamine C', 'prix': '400 FCFA', 'pharmacie': 'Pharmacie Shillo'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Liste des médicaments")),
      body: ListView.builder(
        itemCount: medicaments.length,
        itemBuilder: (context, index) {
          final med = medicaments[index];
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              title: Text(med['nom']!),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Prix: ${med['prix']}'),
                  Text('Pharmacie: ${med['pharmacie']}'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
