
import 'package:flutter/material.dart';
import '../widget/jobcard.dart';

class JobList extends StatelessWidget {
  const JobList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des Jobs"),
      ),
      body: ListView(
        children: [
          JobCard(
            title: "Développeur Flutter",
            company: "Entreprise ABC",
            location: "Tunis",
            onTap: () {
            
             print("Développeur Flutter sélectionné");
            },
          ),
          JobCard(
            title: "Développeur Backend",
            company: "Entreprise XYZ",
            location: "Sousse",
            onTap: () {
              print("Développeur Backend sélectionné");
            },
          ),
          JobCard(
            title: "Designer UI/UX",
            company: "Startup Design",
            location: "Sfax",
            onTap: () {
              print("Designer UI/UX sélectionné");
            },
          ),
        ],
      ),
    );
  }
}

