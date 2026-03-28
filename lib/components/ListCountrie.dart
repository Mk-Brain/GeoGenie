import 'package:flutter/material.dart';
import 'package:le_retour/models/Country_model.dart';
import 'package:le_retour/pages/AboutContry.dart';

// ignore: must_be_immutable
class Listcountrie extends StatefulWidget {
  final List<Country> countries;
  double _currentslidervalue;
  Listcountrie(this.countries, this._currentslidervalue, {super.key});

  @override
  State<Listcountrie> createState() => _ListcountrieState();
}

class _ListcountrieState extends State<Listcountrie> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Padding(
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
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Aboutcontry(country),
                      ),
                    );
                  },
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
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.cyan,
          borderRadius: BorderRadius.circular(50),
        ),
        width: double.infinity,
        height: 40,

        margin: EdgeInsets.only(bottom: 16, left: 16, right: 16),
        child: Slider(
          value: widget._currentslidervalue,
          divisions: (widget.countries.isNotEmpty)
              ? widget.countries.length
              : null,
          onChanged: (newValue) {
            setState(() {
              widget._currentslidervalue = newValue;
            });
            print(widget._currentslidervalue);
          },
          min: 0,
          max: widget.countries.length.toDouble(),
          label: widget._currentslidervalue.round().toString(),
        ),
      ),
    );
  }
}
