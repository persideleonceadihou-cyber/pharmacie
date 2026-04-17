import 'package:flutter/material.dart';

class Profil extends StatefulWidget {
  const Profil({super.key});

  @override
  State<Profil> createState() => _ProfilState();
}

class _ProfilState extends State<Profil> {
  // Informations utilisateur (à remplacer par des données réelles)
  String userName = "AKmal Nasrulloh";
  String userEmail = "akmal@example.com";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon Profil"),
        backgroundColor: const Color.fromARGB(255, 83, 27, 215),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Informations utilisateur
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            userName,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            userEmail,
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Titre des services
            const Text(
              "Services disponibles",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // Grille des boutons (copiée de home.dart)
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _buildMenuButton(context, "Hôpitaux", Icons.location_city),
                _buildMenuButton(context, "Pharmacies", Icons.local_pharmacy),
                _buildMenuButton(context, "Médicaments", Icons.medication),
                _buildMenuButton(context, "Spécialistes", Icons.person_search),
                _buildMenuButton(context, "Rendez-vous", Icons.local_hospital),
                _buildMenuButton(context, "Urgences", Icons.warning),
                _buildMenuButton(context, "image/labo", Icons.image),
                _buildMenuButton(context, "Mes recherches", Icons.history),
              ],
            ),
            const SizedBox(height: 32),
            // Bouton de déconnexion
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _logout,
                icon: const Icon(Icons.logout),
                label: const Text("Se déconnecter"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, String title, IconData icon) {
    return SizedBox(
      width: 110,
      child: ElevatedButton(
        onPressed: () {
          // Navigation vers les pages correspondantes
          if (title == "Hôpitaux") {
            Navigator.pushNamed(context, '/hospi');
          } else if (title == "Pharmacies") {
            Navigator.pushNamed(context, '/pharmaci');
          } else if (title == "Spécialistes") {
            Navigator.pushNamed(context, '/specialiste');
          } else if (title == "Rendez-vous") {
            Navigator.pushNamed(context, '/rendezvous');
          } else if (title == "Médicaments") {
            Navigator.pushNamed(context, '/medic');
          } else if (title == "Urgences") {
            Navigator.pushNamed(context, '/urgences');
          } else if (title == "image/labo") {
            Navigator.pushNamed(context, '/imagerie');
          } else if (title == "Mes recherches") {
            Navigator.pushNamed(context, '/mesrecherches');
          }
          // Pour "Vos avis", on peut ajouter une navigation si nécessaire
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 30,
              color: const Color.fromARGB(255, 54, 125, 192),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Color.fromARGB(255, 45, 43, 43),
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _logout() {
    // Afficher une boîte de dialogue de confirmation
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Déconnexion"),
          content: const Text("Êtes-vous sûr de vouloir vous déconnecter ?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Annuler"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Naviguer vers la page de connexion
                Navigator.pushReplacementNamed(context, '/login');
              },
              child: const Text(
                "Se déconnecter",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}
