import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:le_retour/components/GridCountrie.dart';
import 'package:le_retour/components/ListCountrie.dart';
import 'package:le_retour/models/Country_model.dart';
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

//requette pour recuperer les pays
Future<List<Country>> fetchCountries() async {
  final uri = Uri.parse(
    'https://restcountries.com/v3.1/all?fields=translations,capital,currencies,flags,region,languages,independent',
  );
  //si la requette echoue a cause d'une erreur de reseau,
  //on essaye une fois de plus avant de jeter l'exception
  try {
    http.Response response = await http.get(uri);
    //si la requette réussie, on convertie la reonse en un liste de' objet pays
    //pour les rendre plus facile a manipuler dans l'application
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      print(" $jsonResponse");
      return jsonResponse.map((country) => Country.fromJson(country)).toList();
    } else {
      print(">>>>>>>>>>>>>>>>>> retour ${response.statusCode}");
      throw Exception('Échec du chargement des pays: ${response.statusCode}');
    }
  } on SocketException catch (e) {
    // refaire la requette  apres un delai de 1 seconde, si une erreur de reseau se produit
    print('SocketException: $e — retrying once');
    try {
      await Future.delayed(const Duration(seconds: 3));
      final retryResponse = await http.get(uri);
      if (retryResponse.statusCode == 200) {
        List jsonResponse = json.decode(retryResponse.body);

        return jsonResponse
            .map((country) => Country.fromJson(country))
            .toList();
      }
      throw Exception(
        'Échec du chargement des pays après retry: ${retryResponse.statusCode}',
      );
    } catch (e) {
      rethrow;
    }
  }
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  Future<List<Country>> countries = Future.value([]);
  List<Country> c = [];

  bool isgrid = true;

  Future<void> _refreshCountries() async {
    setState(() {
      countries = fetchCountries();
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    countries = fetchCountries();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Appthem.lightTheme(),
      darkTheme: Appthem.darkTheme(),
      themeMode: ThemeMode.system,
      home: Scaffold(
        key: _scaffoldKey,
        appBar: AppBar(
          actions: <Widget>[
            IconButton(onPressed: () {}, icon: Icon(Icons.search)),
            //boutton de settings permettant de trier les pay
            //et de modifier l'affichage(liste / grille)
            PopupMenuButton<int>(
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 1,
                  child: Row(
                    children: [
                      const Icon(Icons.filter_list),
                      const SizedBox(width: 10),
                      const Text("Trier par"),
                      const Icon(Icons.arrow_drop_down),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 2,
                  child: Row(
                    children: [
                      const Icon(Icons.list),
                      const SizedBox(width: 10),
                      const Text("affichage en liste"),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 3,
                  child: Row(
                    children: [
                      const Icon(Icons.grid_on),
                      const SizedBox(width: 10),
                      const Text("affichage en grille"),
                    ],
                  ),
                ),
              ],
              offset: const Offset(0, 50),
              color: Theme.of(context).primaryColor,
              elevation: 2,
              // on selected we show the dialog box
              onSelected: (value) {
                // if value 1 show dialog
                if (value == 1) {
                  showModalBottomSheet(
                    context: _scaffoldKey.currentContext!,
                    builder: (context) {
                      return Padding(
                        padding: EdgeInsets.all(8),
                        child: Column(
                          children: [
                            ListTile(
                              leading: const Icon(Icons.public),
                              title: const Text('Par continent'),
                              onTap: () {
                                print("Par continent selected");
                              },
                            ),
                            ListTile(
                              leading: const Icon(Icons.people),
                              title: const Text('Par population'),
                              onTap: () {
                                print("Par population selected");
                              },
                            ),
                            ListTile(
                              leading: const Icon(Icons.format_list_numbered),
                              title: const Text('Par nom'),
                              onTap: () {
                                print("Par nom");
                              },
                            ),
                            ListTile(
                              leading: const Icon(Icons.format_list_numbered),
                              title: const Text('Par langue'),
                              onTap: () {
                                print("Par langue");
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ).then((value) {
                    // Handle the value returned from the bottom sheet if needed
                    print("Bottom sheet closed with value: $value");
                  });
                  // if value 2 show dialog
                } else if (value == 2) {
                  setState(() {
                    isgrid = false;
                  });
                } else if (value == 3) {
                  setState(() {
                    isgrid = true;
                  });
                }
              },
            ),
          ],
          title: const Text('GeoGénie'),
          backgroundColor: Colors.blue,
        ),
        body: RefreshIndicator(
          onRefresh: _refreshCountries,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: FutureBuilder(
                    future: countries,
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        print("Erreur lors du chargement des pays: ${snapshot.error}");
                        return Center(
                          
                          child: Text(
                            'Erreur: ${snapshot.error}',
                            style: TextStyle(color: Colors.red),
                          ),
                        );
                      } else if (snapshot.hasData) {
                         c = snapshot.data as List<Country>;
                        print("nombre de pays récupérés: ${c.length}");
                        return isgrid ? Gridcountrie(c) : Listcountrie(c);
                      }
                      return const Center(child: CircularProgressIndicator());
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
