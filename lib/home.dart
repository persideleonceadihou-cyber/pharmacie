import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ListTile(
          contentPadding: EdgeInsets.only(top: 10.0),
          leading: Container(
            color: Colors.grey,
            height: 60,
            width: 60,
            child: Icon(Icons.person),
          ),
          title: Text("Welcome back"),
          subtitle: Text(
            "ADIHOU Perside",
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          trailing: const Icon(Icons.notification_add),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Rechercher",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "vos produits",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 83, 27, 215),
                        ),
                      ),
                      Text(
                        "pharmaceutiques",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "sur Allo Secours",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
                Image.asset('assets/images/img.jpg', width: 100, height: 100),
              ],
            ),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3, // 3 colonnes
              crossAxisSpacing: 15,
              mainAxisSpacing: 25,
              childAspectRatio:
                  0.8, // Ajustez le ratio pour que les boutons soient plus hauts que larges
              children: [
                _buildMenuButton(context, "Hôpitaux", Icons.location_city),
                _buildMenuButton(context, "Pharmacies", Icons.local_pharmacy),
                _buildMenuButton(context, "Médicaments", Icons.medication),
                _buildMenuButton(context, "Spécialistes", Icons.person_search),
                _buildMenuButton(context, "Rendez-vous", Icons.local_hospital),
                _buildMenuButton(context, "Urgences", Icons.warning),
                _buildMenuButton(context, "image/labo", Icons.phone_iphone),
                _buildMenuButton(
                  context,
                  "Mes recherches",
                  Icons.medical_services,
                ),
                _buildMenuButton(context, "Vos avis", Icons.more_horiz),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (int index) {
          setState(() {
            _selectedIndex = index;
          });
          if (index == 1) {
            Navigator.pushNamed(context, '/search');
          } else if (index == 2) {
            Navigator.pushNamed(context, '/profil');
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

Widget _buildMenuButton(BuildContext context, String title, IconData icon) {
  return ElevatedButton(
    onPressed: () {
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
      } else if (title == "profil") {
        Navigator.pushNamed(context, '/profil');
      }
      // Add actions for other buttons as needed
    },
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 30, color: const Color.fromARGB(255, 54, 125, 192)),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(color: Color.fromARGB(255, 45, 43, 43)),
        ),
      ],
    ),
  );
}
