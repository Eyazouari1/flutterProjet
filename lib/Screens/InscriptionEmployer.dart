import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Inscriptionemployer extends StatefulWidget {
  const Inscriptionemployer({super.key});

  @override
  State< Inscriptionemployer > createState() =>
      _InscriptionemployerState();
}

class _InscriptionemployerState extends State< Inscriptionemployer > {

  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        width: MediaQuery.of(context).size.width,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: <Widget>[
                const SizedBox(height: 80),

                const Text(
                  'Job Connect',
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Text(
                  'Inscription employer',
                  style: TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 40),
                buildInput("Name", Icons.person),
                const SizedBox(height: 20),

                buildInput("CV (pdf)",Icons.file_download ),
                const SizedBox(height: 20),

                buildInput("date de naissance",Icons.calendar_today_outlined),
                const SizedBox(height: 20),

              
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: buildDecoration("Email", Icons.email),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Email obligatoire";
                    }
                    if (!value.contains("@")) {
                      return "Email invalide";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                buildInput("Phone number", Icons.phone),

                const SizedBox(height: 20),

              
                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: buildDecoration("Password", Icons.lock),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Mot de passe obligatoire";
                    }
                    if (value.length < 8) {
                      return "Minimum 8 caractères";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

           
                TextFormField(
                  controller: confirmPasswordController,
                  obscureText: true,
                  decoration:
                      buildDecoration("Confirm password", Icons.lock),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Confirmer mot de passe";
                    }
                    if (value != passwordController.text) {
                      return "Mot de passe incorrect";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 40),

                
                MaterialButton(
                  color: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(
                      vertical: 20, horizontal: 80),
                  shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide: BorderSide.none,
                  ),
                  child: const Text(
                    'Register',
                    style: TextStyle(
                      color: CupertinoColors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Inscription réussie"),
                        ),
                      );

                      print(emailController.text);
                      print(passwordController.text);
                    }
                  },
                ),

                const SizedBox(height: 40),

                const Text(
                  'I have an account?',
                  style: TextStyle(fontSize: 15),
                ),

                const SizedBox(height: 15),

                const Text(
                  'login',
                  style: TextStyle(fontSize: 15),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  
  Widget buildInput(String hint, IconData icon) {
    return TextFormField(
      decoration: buildDecoration(hint, icon),
    );
  }

  
  InputDecoration buildDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
