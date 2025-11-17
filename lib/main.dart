import 'package:flutter/material.dart';
import 'package:ussdv_v2/screens/HomeScreen.dart';
import 'package:ussdv_v2/screens/contactscreen.dart';
import 'package:ussdv_v2/screens/forfaitScreen.dart';
import 'package:ussdv_v2/screens/transfertscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'USSD GESTION'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  // Liste des écrans affichés pour chaque onglet
  final List<Widget> _pages = [
    const transfertScreen(),
    const ContactScreen(),
    forfaitScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 42, 45, 52),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 42, 45, 52),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(bottomRight: Radius.circular(70)),
              gradient: LinearGradient(colors: [
                Color.fromARGB(255, 22, 100, 163),
                Color.fromARGB(255, 22, 100, 163),
              ])),
          child: Container(
            decoration: const BoxDecoration(
                borderRadius:
                    BorderRadius.only(bottomRight: Radius.circular(110)),
                gradient: LinearGradient(colors: [
                  Color.fromARGB(255, 22, 100, 163),
                  Colors.indigo,
                  Color.fromARGB(255, 81, 19, 156)
                ])),
          ),
        ),
        title: Center(
          child: Text(
            widget.title,
            style: const TextStyle(fontFamily: 'Game', color: Colors.white),
          ),
        ),
      ),
      body: _pages[_selectedIndex], // Affiche la page sélectionnée
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(110), topRight: Radius.circular(0)),
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 58, 60, 61),
                Color.fromARGB(255, 46, 48, 55),
                Color.fromARGB(255, 47, 43, 52)
              ]),
        ),
        child: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.money),
              label: "transfert"),
            BottomNavigationBarItem(
              icon: Icon(Icons.contact_page),
              label: 'contacts',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.network_wifi_sharp),
              label: 'forfait',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          backgroundColor:
              Colors.transparent, // Important pour que le gradient s'affiche
          onTap: _onItemTapped,
          elevation: 0, // Met à jour l'index sélectionné
        ),
      ),
    );
  }
}
