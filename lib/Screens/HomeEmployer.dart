import 'package:flutter/material.dart';
import 'JobList.dart';

class HomeEmployer extends StatefulWidget {
  const HomeEmployer({super.key});

  @override
  State<HomeEmployer> createState() => _HomeEmployerState();
}

class _HomeEmployerState extends State<HomeEmployer> {

  int selectedIndex = 0;

  
  List<Widget> pages = [
    const JobList(),
    const Center(child: Text("Mes candidatures")),
    const Center(child: Text("Mon profil")),
  ];

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // appBar: AppBar(
        // title: constext("Employee Home") T,
      // ),

      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: changePage,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            label: "Offres",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: "Candidatures",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}
