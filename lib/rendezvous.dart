import 'package:flutter/material.dart';

class Rendezvous extends StatefulWidget {
  const Rendezvous({super.key});

  @override
  State<Rendezvous> createState() => _RendezvousState();
}

class _RendezvousState extends State<Rendezvous> {
  final List<Map<String, String>> specialites = [
    {
      'specialite': 'gynecologie',
      'medecin': 'Dr. Smith',
      'jours': 'Lundi-Vendredi',
      'heures': '8h-17h',
    },
    {
      'specialite': 'cardiologie',
      'medecin': 'Dr. Johnson',
      'jours': 'Lundi-Samedi',
      'heures': '9h-18h',
    },
    {
      'specialite': 'neurologie',
      'medecin': 'Dr. Williams',
      'jours': 'Mardi-Jeudi',
      'heures': '10h-16h',
    },
    {
      'specialite': 'pneumologie',
      'medecin': 'Dr. Brown',
      'jours': 'Lundi-Vendredi',
      'heures': '8h-17h',
    },
    {
      'specialite': 'dermatologie',
      'medecin': 'Dr. Davis',
      'jours': 'Mercredi-Vendredi',
      'heures': '9h-15h',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Prise de rendez-vous")),
      body: ListView.builder(
        itemCount: specialites.length,
        itemBuilder: (context, index) {
          final spec = specialites[index];
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () => _prendreRendezVous(context, spec['specialite']!),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      spec['specialite']!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text('Médecin: ${spec['medecin']}'),
                    Text('Jours: ${spec['jours']}'),
                    Text('Heures: ${spec['heures']}'),
                    const SizedBox(height: 10),
                    const Text(
                      'Cliquez pour prendre rendez-vous',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _prendreRendezVous(BuildContext context, String specialite) async {
    final TimeOfDay? selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (selectedTime != null) {
      // Ici, vous pouvez enregistrer le rendez-vous ou l'envoyer à un serveur
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Rendez-vous pris pour $specialite à ${selectedTime.format(context)}',
          ),
        ),
      );
    }
  }
}
