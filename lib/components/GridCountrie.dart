import 'package:flutter/material.dart';
import 'package:le_retour/models/Country_model.dart';

class Gridcountrie extends StatefulWidget {
  final List<Country> countries;
  const Gridcountrie(this.countries, {super.key});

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
          itemCount: widget.countries.length,
          itemBuilder: (context, int index) {
            Country country = widget.countries[index];
            Map<String, String> flags = country.flagtoMap();
           // print("$index>>>>>>>>>>>>>>> ${country.translations}<<<<<<<<<<<<<<");
            return Stack(
              children: <Widget>[
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.amber,
                  ),
                  child: Image.network(flags['png']!, fit: BoxFit.cover),
                ),
                Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      /*Text(
                        widget.countries[index].independent.toString(),
                        style: const TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),*/
                      //Text('${widget.countries[index].capital}'),
                      //Text(widget.countries[index].currencies),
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
