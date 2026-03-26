import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:le_retour/components/GridCountrie.dart';
import 'package:le_retour/components/ListCountrie.dart';
import 'package:le_retour/fonctions/filter.dart';
import 'package:le_retour/fonctions/sort.dart';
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


Future<List<Country>> fetchCountries() async {
  final uri = Uri.parse(
    'https://restcountries.com/v3.1/all?fields=translations,capital,currencies,flags,region,languages,independent,population,idd,demonyms,maps',
  );
  //si la requette echoue a cause d'une erreur de reseau,
  //on essaye une fois de plus avant de jeter l'exception
  try {
    http.Response response = await http.get(uri);
    //si la requette réussie, on convertie la reonse en un liste de' objet pays
    //pour les rendre plus facile a manipuler dans l'application
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      //print(" $jsonResponse");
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
  int? selectedRadioRegion;
  int? selectedRadioLanguage;
  int? selectedRadioPopulation;
  late double _currentslidervalue;
  bool isgrid = true;
  bool isSortedByNameAsc = false;
  bool isSortedByNameDesc = false;
  bool isSortedByPopulationAsc = false;
  bool isSortedByPopulationDesc = false;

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
                      const Icon(Icons.list),
                      const SizedBox(width: 10),
                      const Text("affichage en liste"),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 2,
                  child: Row(
                    children: [
                      const Icon(Icons.grid_on),
                      const SizedBox(width: 10),
                      const Text("affichage en grille"),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 3,
                  child: Row(
                    children: [
                      const Icon(Icons.sort),
                      const SizedBox(width: 10),
                      const Text("Trier par"),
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
                  setState(() {
                    isgrid = false;
                  });
                } else if (value == 2) {
                  setState(() {
                    isgrid = true;
                  });
                } else if (value == 3) {
                  showModalBottomSheet(
                    context: _scaffoldKey.currentContext!,
                    builder: (context) {
                      return FractionallySizedBox(
                        heightFactor: 0.5,
                        child: ListView(
                          children: <Widget>[
                            ListTile(
                              leading: Icon(Icons.sort_by_alpha),
                              title: Text("Trier par nom (A - Z)"),
                              onTap: () {
                                setState(() {
                                  isSortedByNameAsc = !isSortedByNameAsc;
                                  isSortedByNameDesc = false;
                                  isSortedByPopulationAsc = false;
                                  isSortedByPopulationDesc = false;
                                });
                              },
                            ),
                            ListTile(
                              leading: Icon(Icons.sort_by_alpha),
                              title: Text("Trier par nom (Z - A)"),
                              onTap: () {
                                setState(() {
                                  isSortedByNameAsc = false;
                                  isSortedByNameDesc = !isSortedByNameDesc;
                                  isSortedByPopulationAsc = false;
                                  isSortedByPopulationDesc = false;
                                });
                              },
                            ),
                            ListTile(
                              leading: Icon(Icons.people),
                              title: Text("Trier par population (croissant)"),
                              onTap: () {
                                setState(() {
                                  isSortedByNameAsc = false;
                                  isSortedByNameDesc = false;
                                  isSortedByPopulationAsc =
                                      !isSortedByPopulationAsc;
                                  isSortedByPopulationDesc = false;
                                });
                              },
                            ),
                            ListTile(
                              leading: Icon(Icons.people),
                              title: Text("Trier par population (décroissant)"),
                              onTap: () {
                                setState(() {
                                  isSortedByNameAsc = false;
                                  isSortedByNameDesc = false;
                                  isSortedByPopulationAsc = false;
                                  isSortedByPopulationDesc =
                                      !isSortedByPopulationDesc;
                                });
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ],
          title: const Text('GeoGénie'),
          backgroundColor: Colors.blue,
        ),
        body: RefreshIndicator(
          onRefresh: _refreshCountries,
          child: FutureBuilder(
            future: countries,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                print("Erreur lors du chargement des pays: ${snapshot.error}");
                return SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Center(
                      child: Text(
                        'Erreur: ${snapshot.error}',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),
                    ),
                  ),
                );
              } else if (snapshot.hasData) {
                c = snapshot.data as List<Country>;
                print("nombre de pays récupérés: ${c.length}");
                //appliquer les filtres sur la liste des pays avant de les afficher
                c = filterCountriesByRegion(c, selectedRadioRegion);
                c = filterCountriesByPopulation(c, selectedRadioPopulation);
                c = filterCountriesByLanguage(c, selectedRadioLanguage);
                //appliquer les tris sur la liste des pays avant de les afficher
                sortCountriesByNameAsc(c, isSortedByNameAsc);
                sortCountriesByPopulationAsc(c, isSortedByPopulationAsc);
                sortCountriesByNameDesc(c, isSortedByNameDesc);
                sortCountriesByPopulationDesc(c, isSortedByPopulationDesc);
                _currentslidervalue = c.length.toDouble();
                return isgrid
                    ? Gridcountrie(c, _currentslidervalue)
                    : Listcountrie(c, _currentslidervalue);
              }
              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
        floatingActionButton: Transform.translate(
          offset: const Offset(0, -25),

          child: FloatingActionButton(
            onPressed: () {
              showModalBottomSheet(
                context: _scaffoldKey.currentContext!,
                isScrollControlled: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                builder: (context) {
                  return FractionallySizedBox(
                    heightFactor: 0.5,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      color: const Color.fromRGBO(255, 255, 255, 1),
                      child: ListView(
                        children: <Widget>[
                          Text(
                            "Filtre par continent",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          GridView(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 4,
                                ),
                            children: [
                              RadioListTile(
                                toggleable: true,
                                value: 1,
                                groupValue: selectedRadioRegion,
                                onChanged: (value) {
                                  setState(() {
                                    selectedRadioRegion = value;
                                  });
                                },
                                title: Text("Afrique"),
                              ),
                              RadioListTile(
                                value: 2,
                                toggleable: true,
                                groupValue: selectedRadioRegion,
                                onChanged: (value) {
                                  setState(() {
                                    selectedRadioRegion = value;
                                  });
                                },
                                title: Text("Amérique"),
                              ),
                              RadioListTile(
                                value: 3,
                                toggleable: true,
                                groupValue: selectedRadioRegion,
                                onChanged: (value) {
                                  setState(() {
                                    selectedRadioRegion = value;
                                  });
                                },
                                title: Text("Asie"),
                              ),
                              RadioListTile(
                                value: 4,
                                toggleable: true,
                                groupValue: selectedRadioRegion,
                                onChanged: (value) {
                                  setState(() {
                                    selectedRadioRegion = value;
                                  });
                                },
                                title: Text("Europe"),
                              ),
                              RadioListTile(
                                value: 5,
                                toggleable: true,
                                groupValue: selectedRadioRegion,
                                onChanged: (value) {
                                  setState(() {
                                    selectedRadioRegion = value;
                                  });
                                },
                                title: Text("Océanie"),
                              ),
                            ],
                          ),
                          Text(
                            "Filtre par langue populaire",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          GridView(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 4,
                                ),
                            children: [
                              RadioListTile(
                                toggleable: true,
                                value: 1,
                                groupValue: selectedRadioLanguage,
                                onChanged: (value) {
                                  setState(() {
                                    selectedRadioLanguage = value;
                                  });
                                },
                                title: Text("Français"),
                              ),
                              RadioListTile(
                                value: 2,
                                toggleable: true,
                                groupValue: selectedRadioLanguage,
                                onChanged: (value) {
                                  setState(() {
                                    selectedRadioLanguage = value;
                                  });
                                },
                                title: Text("Anglais"),
                              ),
                              RadioListTile(
                                value: 3,
                                toggleable: true,
                                groupValue: selectedRadioLanguage,
                                onChanged: (value) {
                                  setState(() {
                                    selectedRadioLanguage = value;
                                  });
                                },
                                title: Text("Espaniol"),
                              ),
                              RadioListTile(
                                value: 4,
                                toggleable: true,
                                groupValue: selectedRadioLanguage,
                                onChanged: (value) {
                                  setState(() {
                                    selectedRadioLanguage = value;
                                  });
                                },
                                title: Text("Arabe"),
                              ),
                            ],
                          ),
                          Text(
                            "Filtrer par population",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          GridView(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 4,
                                ),
                            children: [
                              RadioListTile(
                                toggleable: true,
                                value: 1,
                                groupValue: selectedRadioPopulation,
                                onChanged: (value) {
                                  setState(() {
                                    selectedRadioPopulation = value;
                                  });
                                },
                                title: Text("Fortement peuplé"),
                              ),
                              RadioListTile(
                                value: 2,
                                toggleable: true,
                                groupValue: selectedRadioPopulation,
                                onChanged: (value) {
                                  setState(() {
                                    selectedRadioPopulation = value;
                                  });
                                },
                                title: Text("Moyennement peuplé"),
                              ),
                              RadioListTile(
                                value: 3,
                                toggleable: true,
                                groupValue: selectedRadioPopulation,
                                onChanged: (value) {
                                  setState(() {
                                    selectedRadioPopulation = value;
                                  });
                                },
                                title: Text("Faiblement peuplé"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
            child: const Icon(Icons.filter_list),
          ),
        ),
        extendBody: true,
      ),
    );
  }
}
