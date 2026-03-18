class Country {
  Map<String, dynamic> flags;
  Map<String, dynamic> translations;
  Map<String, dynamic> currencies;
  bool independent;
  Map<String, dynamic>? languages;
  List<String>? capital;
  String region;

  Country({
    required this.flags,
    required this.translations,
    required this.currencies,
    required this.independent,
    required this.languages,
    required this.capital,
    required this.region,
  });

  // Convertit la chaîne de caractères des drapeaux en une Map<String, String>
  Map<String, String> flagtoMap() {
    Map<String, String> myMap = {};
    /*
    List<String> infoFlag = this.flags
        .replaceAll("{", "")
        .replaceAll("}", "")
        .replaceAll(".png,", ".png|")
        .replaceAll(".svg,", ".svg|")
        .split('|');

    for (String item in infoFlag) {
      List<String> keyValue = item.split(': ');
      if (keyValue.length == 2) {
        myMap[keyValue[0].trim()] = keyValue[1].trim();
      }
    }*/
    return myMap;
  }

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      flags: json["flags"],
      translations: json["translations"],
      currencies: json["currencies"],
      languages: json["languages"],
      independent: json["independent"] as bool,
      capital: List<String>.from(json["capital"].map((x) => x)),
      region: json["region"].toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    "flags": flags,
    "translations": translations,
    "currencies": currencies,
    "languages": languages,
    "independent": independent,
    "capital": List<dynamic>.from(capital!.map((x) => x)),
    "region": region,
  };
}
