import 'package:flutter/material.dart';
import 'package:le_retour/models/Country_model.dart';

class Aboutcontry extends StatefulWidget {
  final Country country;
  const Aboutcontry(this.country, {super.key});

  @override
  State<Aboutcontry> createState() => _AboutcontryState();
}

class _AboutcontryState extends State<Aboutcontry> {
  @override
  Widget build(BuildContext context) {
    List<String> codeMonnaie = widget.country.currencies.keys.toList();
    var ListMonnaie = [];
    for (var key in codeMonnaie) {
      ListMonnaie.add("$key(${widget.country.currencies[key]['symbol']})");
    }
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(left: 8, right: 8, top: 72, bottom: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          spacing: 8,
          children: [
            Image.network(
              widget.country.flags['png'],
              width: 200,
              height: 150,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingprogress) {
                if (loadingprogress == null) return child;
                return const CircularProgressIndicator();
              },
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.error);
              },
            ),
            Text(
              widget.country.translations['fra']['common'] ?? "Aucun nom",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(
               width: double.infinity,
              child: Card(
                elevation: 16,
                child: Text(
                  widget.country.flags['alt'],
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
            Card(
              elevation: 16,
              shadowColor: Colors.grey,
              child: ListTile(
                title: Text(
                  "Population :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: Text("${widget.country.population} habitants"),
              ),
            ),
            Card(
              elevation: 16,
              shadowColor: Colors.grey,
              child: ListTile(
                title: Text(
                  "Capital :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: Text(widget.country.capital.toString()),
              ),
            ),
            Card(
              elevation: 16,
              shadowColor: Colors.grey,
              child: ListTile(
                title: Text(
                  "Langues :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: Text("${widget.country.languages!.values.toList()}"),
              ),
            ),
            Card(
              elevation: 16,
              shadowColor: Colors.grey,
              child: ListTile(
                title: Text(
                  "Continant :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: Text(widget.country.region),
              ),
            ),
            Card(
              elevation: 16,
              shadowColor: Colors.grey,
              child: ListTile(
                title: Text(
                  "Superficie :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Card(
              elevation: 16,
              shadowColor: Colors.grey,
              child: ListTile(
                title: Text(
                  "Code de Monnaies :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: Text(ListMonnaie.toString()),
              ),
            ),
            Card(
              elevation: 16,
              shadowColor: Colors.grey,
              child: ListTile(
                title: Text(
                  "Nom habitants :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Card(
              elevation: 16,
              shadowColor: Colors.grey,
              child: ListTile(
                title: Text(
                  "Id téléphonique :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
