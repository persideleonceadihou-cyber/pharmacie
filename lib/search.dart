import 'package:flutter/material.dart';

class Search extends StatefulWidget {
  final List<String> searchHistory;
  final Function(String) onSearch;

  const Search({
    super.key,
    required this.searchHistory,
    required this.onSearch,
  });

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.isNotEmpty) {
      widget.onSearch(query);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Recherche: $query')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rechercher')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Rechercher un médicament, hôpital...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => _searchController.clear(),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onSubmitted: _performSearch,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => _performSearch(_searchController.text),
              icon: const Icon(Icons.search),
              label: const Text('Rechercher'),
            ),
            const SizedBox(height: 24),
            if (_searchController.text.isEmpty &&
                widget.searchHistory.isNotEmpty) ...[
              const Text(
                'Recherches récentes:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  itemCount: widget.searchHistory.length,
                  itemBuilder: (context, index) {
                    final search = widget.searchHistory[index];
                    return ListTile(
                      leading: const Icon(Icons.history),
                      title: Text(search),
                      onTap: () => _performSearch(search),
                    );
                  },
                ),
              ),
            ] else if (_searchController.text.isEmpty)
              const Expanded(
                child: Center(child: Text('Aucune recherche récente')),
              ),
          ],
        ),
      ),
    );
  }
}
