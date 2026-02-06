import 'package:flutter/material.dart';
import 'package:job_connect/Screens/HomeEmployer.dart';
import 'package:job_connect/Screens/InscriptionEmployer.dart';
import 'package:job_connect/Screens/InscriptionEntreprise.dart';
import 'package:job_connect/Screens/JobDetail.dart';
import 'package:job_connect/Screens/JobList.dart';
import 'package:job_connect/Screens/SignUp.dart';
import 'package:job_connect/widget/JobCard.dart';
import 'Screens/Login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Login',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
       home: const Login(), 
    
     
    );
  }
}

