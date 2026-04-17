import 'package:flutter/material.dart';
import 'login.dart';
import 'home.dart';
import 'hospi.dart';
import 'pharmaci.dart';
import 'specialiste.dart';
import 'rendezvous.dart';
import 'medic.dart';
import 'urgences.dart';
import 'imagerie.dart';
import 'search.dart';
import 'mesrecherches.dart';
import 'search_manager.dart';
import 'profil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Allo Secours',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: "/login",
      routes: {
        "/login": (context) => const Login(),
        "/home": (context) => const Home(),
        "/hospi": (context) => const Hospi(),
        "/pharmaci": (context) => const Pharmaci(),
        "/specialiste": (context) => const Specialiste(),
        "/rendezvous": (context) => const Rendezvous(),
        "/medic": (context) => const Medic(),
        "/urgences": (context) => const Urgences(),
        "/imagerie": (context) => const Imagerie(),
        "/search": (context) => _SearchWrapper(),
        "/mesrecherches": (context) => _MesRecherchesWrapper(),
        "/profil": (context) => const Profil(),
      },
    );
  }
}

class _SearchWrapper extends StatefulWidget {
  @override
  State<_SearchWrapper> createState() => _SearchWrapperState();
}

class _SearchWrapperState extends State<_SearchWrapper> {
  final SearchManager _searchManager = SearchManager();

  void _handleSearch(String query) {
    _searchManager.addSearch(query);
  }

  @override
  Widget build(BuildContext context) {
    return Search(
      searchHistory: _searchManager.searchHistory,
      onSearch: _handleSearch,
    );
  }
}

class _MesRecherchesWrapper extends StatefulWidget {
  @override
  State<_MesRecherchesWrapper> createState() => _MesRecherchesWrapperState();
}

class _MesRecherchesWrapperState extends State<_MesRecherchesWrapper> {
  final SearchManager _searchManager = SearchManager();

  void _handleSearch(String query) {
    _searchManager.addSearch(query);
  }

  @override
  Widget build(BuildContext context) {
    return MesRecherches(
      searchHistory: _searchManager.searchHistory,
      onSearch: _handleSearch,
    );
  }
}
