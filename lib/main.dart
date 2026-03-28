import 'package:flutter/material.dart';

import 'package:le_retour/pages/HomePage.dart';

import 'package:le_retour/themes/AppThem.dart';

/// L'application geogenie presente l'ensemble des pays du globe
/// en utilisant l'API https://restcontries.com/v3.1/all
/// fonctionnalité :
///    affiche l'ensemble des pays(drapeaux) dans une grille
///    afficher une donner les information sur un pays lorsqu'on clique sur son drapeau
///    filtrer les pays (par nombre dans la grille, par continant, par population)
///    afficher la localisarion d'un pays sur la map

void main() {
  runApp(const App());
}


class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Appthem.lightTheme(),
      darkTheme: Appthem.darkTheme(),
      themeMode: ThemeMode.system,
      home: Homepage(),
    );
  }
}
