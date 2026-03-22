import 'package:le_retour/models/Country_model.dart';

List<Country> filterCountriesByRegion(List<Country> countries, int ? selectedRadioRegion) {
  if (selectedRadioRegion == null) {
    return countries;
  }
  switch (selectedRadioRegion) {
    case 1:
      return countries.where((country) => country.region == "Africa").toList();
    case 2:
      return countries.where((country) => country.region == "Americas").toList();
    case 3:
      return countries.where((country) => country.region == "Asia").toList();
    case 4:
      return countries.where((country) => country.region == "Europe").toList();
    case 5:
      return countries.where((country) => country.region == "Oceania").toList();
    default:
      return countries;
  }
}

List<Country> filterCountriesByLanguage(List<Country> countries, int ? selectedRadioLanguage) {
  if (selectedRadioLanguage == null) {
    return countries;
  }
  switch (selectedRadioLanguage) {
    case 1:
      return countries.where((country) => country.languages != null && country.languages!.containsKey("fra")).toList();
    case 2:
      return countries.where((country) => country.languages != null && country.languages!.containsKey("eng")).toList();
    case 3:
      return countries.where((country) => country.languages != null && country.languages!.containsKey("spa")).toList();
    case 4:
      return countries.where((country) => country.languages != null && country.languages!.containsKey("ara")).toList();
    
    default:
      return countries;
  }
}

List<Country> filterCountriesByPopulation(List<Country> countries, int ? selectedRadioPopulation) {
  if (selectedRadioPopulation == null) {
    return countries;
  }
  switch (selectedRadioPopulation) {
    case 1:
      return countries.where((country) => country.population >= 50000000).toList();
    case 2:
      return countries.where((country) => country.population >= 10000000 && country.population < 50000000).toList();
    case 3:
      return countries.where((country) => country.population < 10000000).toList();
    default:
      return countries;
  }
}
