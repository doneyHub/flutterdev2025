import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Jours aléatoires",
      home: JoursAleatoires(),
    );
  }
}

class JoursAleatoires extends StatefulWidget {
  const JoursAleatoires({super.key});

  @override
  State<JoursAleatoires> createState() => _JoursAleatoiresState();
}

class _JoursAleatoiresState extends State<JoursAleatoires> {

  List<String> joursdelaSemaine = [
    "Lundi",
    "mardi",
    "Mercredi",
    "Jeudi",
    "Vendredi",
    "Samedi",
    "Dimanche"
  ];

  int indexJourActuel=0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( 
        title: Text("Application jours aléatoires", 
                    style: TextStyle(fontSize: 25,
                                     color: Colors.white70,
        ), 
        ),
                    centerTitle: true,
                    backgroundColor: Colors.blue,
        ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text("Cliquer pour voir un nouveau jour",
                       style: TextStyle(fontSize: 25,
                                        color: Colors.red,
                                       ),
                      ),
            Text(
                  joursdelaSemaine[indexJourActuel] ,
                  style: TextStyle(fontSize: 40,
                                   color: Colors.green,
                                   fontWeight: FontWeight.bold,
                                  ),
                      ),
            ElevatedButton(onPressed: () {
              setState(() {
                indexJourActuel=Random().nextInt(7);
              });
            }, 
            
        style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue, 
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10), 
    ),
  ),
  child: Text("Generer un jour",)
            )
          ],
        )
      ),
    );
  }
}