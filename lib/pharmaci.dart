import 'package:flutter/material.dart';


class Pharmaci extends StatefulWidget {
  const Pharmaci({super.key});

  @override
  State<Pharmaci> createState() => _PharmaciState();
}

class _PharmaciState extends State<Pharmaci> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("la liste des pharmacies"),
      ),
      body: ListView(
        children: [
          Item( Text("Pharmacie concorde"), Text("cotonou"), Text("localisation ")),
          Item( Text("Pharmacie  shillo"), Text("Adresse 2"), Text("Contact 2")),
          Item( Text("Pharmacie camp-Guezo"), Text("Adresse 3"), Text("Contact 3")),
          Item( Text("Pharmacie 4"), Text("Adresse 4"), Text("Contact 4")),
          Item( Text("Pharmacie 5"), Text("Adresse 5"), Text("Contact 5")),
        ],
      ),
      
    );
      
    
  }
}
Widget Item(Text nom, Text adresse, Text contact) {
  return Card(
    child: ListTile(
      title: nom,
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          adresse,
          contact,
        ],
      ),
    ),
  );
}