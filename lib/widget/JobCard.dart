import 'package:flutter/material.dart';

class JobCard extends StatelessWidget {

  final String title;
  final String company;
  final String location;
  final VoidCallback onTap;

  const JobCard({
    super.key,
    required this.title,
    required this.company,
    required this.location,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: const EdgeInsets.all(10),

      child: ListTile(
        title: Text(title),
        subtitle: Text("$company • $location"),
        leading: const Icon(Icons.work),
        trailing: const Icon(Icons.arrow_forward),
        onTap: onTap,
      ),
    );
  }
}
