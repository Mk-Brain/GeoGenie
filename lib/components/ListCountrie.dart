import 'package:flutter/material.dart';
import 'package:le_retour/models/Country_model.dart';

class Listcountrie extends StatefulWidget {
  final List<Country> countries;
  final double _currentslidervalue;
  const Listcountrie(this.countries, this._currentslidervalue, {super.key});

  @override
  State<Listcountrie> createState() => _ListcountrieState();
}

class _ListcountrieState extends State<Listcountrie> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8, top: 4),
      child: Scrollbar(
        scrollbarOrientation: ScrollbarOrientation.left,
        child: ListView.builder(
          itemCount: widget._currentslidervalue.round().toInt(),
          itemBuilder: (context, int index) {
            Country country = widget.countries[index];
            //print("$index>>>>>> translations >>>>>>>>>> ${country.translations}<<<<<<<<<<<<<<");
          
            return Card(
              child: ListTile(
                leading: Image.network(
                  country.flags['png'],
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const CircularProgressIndicator();
                  },
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.error),
                  width: 100,
                ),
                title: Text(
                  country.translations['fra']['common'] ?? "Aucun nom",
                ),
                subtitle: Text("${country.population} habitants"),
              ),
            );
          },
        ),
      ),
    );
  }
}
