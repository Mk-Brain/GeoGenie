import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:le_retour/models/Country_model.dart';

Future<List<Country>> fetchCountries() async {
  final uri = Uri.parse(
    'https://restcountries.com/v3.1/all?fields=latlng,translations,capital,area,flags,region,languages,population,idd,demonyms',
  ); //,idd,demonyms,maps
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
