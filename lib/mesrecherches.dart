import 'package:flutter/material.dart';

class MesRecherches extends StatelessWidget {
  final List<String> searchHistory;
  final Function(String) onSearch;

  const MesRecherches({
    super.key,
    required this.searchHistory,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes recherches')),
      body: searchHistory.isEmpty
          ? const Center(child: Text('Aucune recherche enregistrée'))
          : ListView.builder(
              itemCount: searchHistory.length,
              itemBuilder: (context, index) {
                final search = searchHistory[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6.0,
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.search),
                    title: Text(search),
                    trailing: IconButton(
                      icon: const Icon(Icons.arrow_forward),
                      onPressed: () => onSearch(search),
                    ),
                    onTap: () => onSearch(search),
                  ),
                );
              },
            ),
    );
  }
}
