import 'package:flutter/material.dart';

class HomeEntreprise extends StatefulWidget {
  const HomeEntreprise({super.key});

  @override
  State<HomeEntreprise> createState() => _HomeEntrepriseState();
}

class _HomeEntrepriseState extends State<HomeEntreprise> {

  int selectedIndex = 0;

  final List<Widget> pages = [
    const Center(child: Text("Mes Offres")),
    const Center(child: Text("Ajouter Offre")),
    const Center(child: Text("Profil Entreprise")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // appBar: AppBar(
        // title: const Text("entreprise Dashboard"),
      // ),

      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            label: "Offres",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: "Ajouter",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}
