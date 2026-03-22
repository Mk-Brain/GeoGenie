import 'package:flutter/material.dart';
import 'package:le_retour/models/Country_model.dart';

class Gridcountrie extends StatefulWidget {
  final List<Country> countries;
  final double _currentslidervalue;
  const Gridcountrie(this.countries, this._currentslidervalue, {super.key});

  @override
  State<Gridcountrie> createState() => _GridcountrieState();
}

class _GridcountrieState extends State<Gridcountrie> {
  @override
  Widget build(BuildContext context) {
    
    return Padding(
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
              "$index>>>>>> translations >>>>>>>>>> ${country.languages}<<<<<<<<<<<<<<",
            );

            return Stack(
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
                        country.translations['fra']['common'] ?? "Aucun nom",
                      ),
                      Text("${country.population} habitants"),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
