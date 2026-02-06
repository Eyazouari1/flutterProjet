import 'package:flutter/material.dart';

class JobDetail extends StatelessWidget {

  final String title;
  final String company;
  final String description;

  const JobDetail({
    super.key,
    required this.title,
    required this.company,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Détails Offre"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              company,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Text(description),

            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Candidature envoyée")),
                  );
                },
                child: const Text("Postuler"),
              ),
            )

          ],
        ),
      ),
    );
  }
}

