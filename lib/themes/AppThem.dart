import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Appthem {
  static ThemeData lightTheme() {
    /**fonction qui définit le theme claire de l'app :
     * couleur blue pour l'appbar
     * couleur blue sombre pour la Status Bar
     * icone blanches
     */
    ThemeData theme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primarySwatch: Colors.lightBlue,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.lightBlue,
        iconTheme: IconThemeData(color: Colors.white),
        //personnalisation de la barre de status
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Color.fromARGB(255, 3, 134, 241),
          statusBarBrightness: Brightness.dark,
        ),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
      ),
      textTheme: TextTheme(
        bodyMedium: TextStyle(
          fontSize: 16,
          color: Colors.white,
          fontStyle: FontStyle.italic,
        ),
      ),

      scaffoldBackgroundColor: const Color.fromARGB(221, 2, 77, 139),
    );
    return theme;
  }

  static ThemeData darkTheme() {
    /**fonction qui définit le theme sombre de l'app :
     */
    ThemeData theme = ThemeData(
      brightness: Brightness.dark,
      primarySwatch: Colors.blue,
    );
    return theme;
  }
}
