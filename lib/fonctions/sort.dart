import 'package:le_retour/models/Country_model.dart';

void sortCountriesByNameAsc(List<Country> countries, bool flag) {
  if (!flag) {
    return;
  }
  
   countries.sort((a, b) {
    String nameA = a.translations['fra']?['common'] ?? '';
    String nameB = b.translations['fra']?['common'] ?? '';
    return nameA.toLowerCase().compareTo(nameB.toLowerCase());
  });
}

void sortCountriesByNameDesc(List<Country> countries, bool flag) {
  if (!flag) {
    return;
  }
  
   countries.sort((a, b) {
    String nameA = a.translations['fra']?['common'] ?? '';
    String nameB = b.translations['fra']?['common'] ?? '';
    return nameB.toLowerCase().compareTo(nameA.toLowerCase());
  });
}

void sortCountriesByPopulationAsc(List<Country> countries, bool flag) {
  if (!flag) {
    return;
  }
   countries.sort((a, b) {
    int popA = a.population;
    int popB = b.population;
    return popA.compareTo(popB);
  });
}

void sortCountriesByPopulationDesc(List<Country> countries, bool flag) {
  if (!flag) {
    return;
  }
   countries.sort((a, b) {
    int popA = a.population;
    int popB = b.population;
    return popB.compareTo(popA);
  });
}
