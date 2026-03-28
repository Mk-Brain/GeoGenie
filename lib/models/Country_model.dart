class Country {
  Map<String, dynamic> flags;
  Map<String, dynamic> translations;
  double area;
  Map<String, dynamic>? idd;
  Map<String, dynamic>? demonyms;
  List<double>? latlng;
  Map<String, dynamic>? languages;
  List<String>? capital;
  String region;
  int population;

  Country({
    required this.flags,
    required this.translations,
    required this.area,
    required this.latlng,
    required this.idd,
    required this.demonyms,
    required this.languages,
    required this.capital,
    required this.region,
    required this.population,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      flags: json["flags"],
      translations: json["translations"],
      area: (json["area"] ?? 0.0),
      languages: json["languages"],
      latlng: List<double>.from(json["latlng"].map((x) => x)),
      idd: json["idd"],
      demonyms: json["demonyms"],
      capital: List<String>.from(json["capital"].map((x) => x)),
      region: json["region"].toString(),
      population: json["population"] as int,
    );
  }

  Map<String, dynamic> toJson() => {
    "flags": flags,
    "translations": translations,
    "area": area,
    "languages": languages,
    "latlng": latlng,
    "idd": idd,
    "demonyms": demonyms,
    "capital": List<dynamic>.from(capital!.map((x) => x)),
    "region": region,
    "population": population,
  };
}
