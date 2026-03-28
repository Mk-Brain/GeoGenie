import 'package:flutter/material.dart';
import 'package:le_retour/models/Country_model.dart';
import 'package:le_retour/pages/AboutContry.dart';

// ignore: must_be_immutable
class Gridcountrie extends StatefulWidget {
  final List<Country> countries;
  double _currentslidervalue;
  Gridcountrie(this.countries, this._currentslidervalue, {super.key});

  @override
  State<Gridcountrie> createState() => _GridcountrieState();
}

class _GridcountrieState extends State<Gridcountrie> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Padding(
        padding: const EdgeInsets.only(left: 8, right: 8, top: 4),
        child: Scrollbar(
          scrollbarOrientation: ScrollbarOrientation.left,
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              crossAxisCount: 2,
            ),
            itemCount: widget._currentslidervalue.round().toInt(),
            itemBuilder: (context, int index) {
              Country country = widget.countries[index];
              print(
                "$index>>>>>> translations >>>>>>>>>> ${country.currencies}<<<<<<<<<<<<<<",
              );

              return GestureDetector(
                child: Stack(
                  children: <Widget>[
                    Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.amber,
                      ),
                      child: Image.network(
                        country.flags['png']!,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const CircularProgressIndicator();
                        },
                        errorBuilder: (context, error, stackTrace) =>
                            Icon(Icons.error),
                        width: 100,
                      ),
                    ),
                    Container(
                      height: 60,
                      width: double.infinity,
                      margin: EdgeInsets.only(top: 140),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            country.translations['fra']['common'] ??
                                "Aucun nom",
                          ),
                          Text("${country.population} habitants"),
                        ],
                      ),
                    ),
                  ],
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Aboutcontry(country),
                    ),
                  );
                },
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
