// Gestionnaire global pour l'historique des recherches
class SearchManager {
  static final SearchManager _instance = SearchManager._internal();
  final List<String> _searchHistory = [];

  SearchManager._internal();

  factory SearchManager() {
    return _instance;
  }

  List<String> get searchHistory => _searchHistory;

  void addSearch(String query) {
    if (!_searchHistory.contains(query)) {
      _searchHistory.insert(0, query);
      // Limiter l'historique à 20 recherches
      if (_searchHistory.length > 20) {
        _searchHistory.removeLast();
      }
    }
  }

  void clearHistory() {
    _searchHistory.clear();
  }
}
