import 'package:flutter/material.dart';


class Hospi extends StatefulWidget {
  const Hospi({super.key});

  @override
  State<Hospi> createState() => _HospiState();
}

class _HospiState extends State<Hospi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("la liste des hopitaux"),
      ),
      body: ListView(
        children: [
          hospiItem( Text("Saint Joseph"), Text("cotonou"), Text("localisation ")),
          hospiItem( Text("Hopital 2"), Text("Adresse 2"), Text("Contact 2")),
          hospiItem( Text("Hopital 3"), Text("Adresse 3"), Text("Contact 3")),
          hospiItem( Text("Hopital 4"), Text("Adresse 4"), Text("Contact 4")),
          hospiItem( Text("Hopital 5"), Text("Adresse 5"), Text("Contact 5")),
        ],
      ),
      
    );
      
    
  }
}
Widget hospiItem(Text nom, Text adresse, Text contact) {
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