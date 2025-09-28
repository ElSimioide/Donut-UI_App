// ignore_for_file: use_key_in_widget_constructors
import 'package:DonutApp/util/donut_tile.dart';
import 'package:flutter/material.dart';


// ignore: must_be_immutable
class DonutTab extends StatelessWidget {
  //List of donuts
  List donutsOnSale = [
    // Tonos pastel para postres
    ['Strawberry', '25', Color(0xFFFFC1CC), 'lib/Donuts/sugar.png'], // rosa pastel
    ['Chocolate', '30', Color(0xFFD7BFAE), 'lib/Donuts/donut.png'], // marrón claro pastel
    ['Sugar', '30', Color(0xFFFFF1C1), 'lib/Donuts/food1.png'],      // amarillo pastel
    ['Grape covered', '35', Color(0xFFE1C1FF), 'lib/Donuts/food.png'], // lila pastel
    ['Choco chip', '35', Color(0xFFB5EAD7), 'lib/Donuts/food2.png'], // verde menta pastel
    ['Choco cake', '40', Color(0xFFFFDAC1), 'lib/Donuts/donut1.png'], // durazno pastel
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: donutsOnSale.length,
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.45,
      ),
      itemBuilder: (context, index) {
        return DonutTile(
          donutFlavor: donutsOnSale[index][0],
          donutPrice: donutsOnSale[index][1],
          donutColor: donutsOnSale[index][2],
          imageName: donutsOnSale[index][3],
        );
      },
    );
  }
}