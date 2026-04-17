import 'package:flutter/material.dart';

class Specialiste extends StatefulWidget {
  const Specialiste({super.key});

  @override
  State<Specialiste> createState() => _SpecialisteState();
}

class _SpecialisteState extends State<Specialiste> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("la liste des spécialistes")),
      body: ListView(
        children: [
          SpecialisteItem(
            Text("gynecologie"),
            Text("Dr. Smith"),
            const Text("Prendre rendez-vous"),
            Text("Lundi-Vendredi"),
            Text("8h-17h"),
          ),
          SpecialisteItem(
            Text("cardiologie"),
            Text("Dr. Johnson"),
            const Text("Prendre rendez-vous"),
            Text("Lundi-Samedi"),
            Text("9h-18h"),
          ),
          SpecialisteItem(
            Text("neurologie"),
            Text("Dr. Williams"),
            const Text("Prendre rendez-vous"),
            Text("Mardi-Jeudi"),
            Text("10h-16h"),
          ),
          SpecialisteItem(
            Text("pneumologie"),
            Text("Dr. Brown"),
           const Text("Prendre rendez-vous"),
            Text("Lundi-Vendredi"),
            Text("8h-17h"),
          ),
          SpecialisteItem(
            Text("dermatologie"),
            Text("Dr. Davis"),
            const Text("Prendre rendez-vous"),
            Text("Mercredi-Vendredi"),
            Text("9h-15h"),
          ),
        ],
      ),
    );
  }
}

Widget SpecialisteItem(
  Text nom,
  Text medecin,
  Text contact,
  Text jours,
  Text heures,
) {
  return Card(
    child: ListTile(
      title: nom,
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [medecin, contact, jours, heures],
      ),
    ),
  );
}

