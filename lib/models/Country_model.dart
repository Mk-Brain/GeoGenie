class Country {
  Map<String, dynamic> flags;
  Map<String, dynamic> translations;
  Map<String, dynamic> currencies;
  bool independent;
  Map<String, dynamic>? languages;
  List<String>? capital;
  String region;
  int population;

  Country({
    required this.flags,
    required this.translations,
    required this.currencies,
    required this.independent,
    required this.languages,
    required this.capital,
    required this.region,
    required this.population,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      flags: json["flags"],
      translations: json["translations"],
      currencies: json["currencies"],
      languages: json["languages"],
      independent: json["independent"] as bool,
      capital: List<String>.from(json["capital"].map((x) => x)),
      region: json["region"].toString(),
      population: json["population"] as int,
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
    "population": population,
  };
}
