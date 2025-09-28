// lib/util/donut_tile.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_model.dart';

class DonutTile extends StatelessWidget {
  final String donutFlavor;
  final String donutPrice; // si puedes cambiar a double mejor, pero esto funciona
  final Color donutColor;
  final String imageName;

  final double borderRadius = 12;

  DonutTile({
    super.key,
    required this.donutFlavor,
    required this.donutPrice,
    required this.donutColor,
    required this.imageName,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        height: 180,
        decoration: BoxDecoration(
          color: donutColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // price arriba
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: HSLColor.fromColor(donutColor).withLightness((HSLColor.fromColor(donutColor).lightness - 0.18).clamp(0.0, 1.0)).toColor(),
                    border: Border.all(color: HSLColor.fromColor(donutColor).withLightness((HSLColor.fromColor(donutColor).lightness - 0.28).clamp(0.0, 1.0)).toColor(), width: 2),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(borderRadius),
                      topRight: Radius.circular(borderRadius),
                    ),
                  ),
                  padding: EdgeInsets.all(12),
                  child: Text(
                    '\$$donutPrice',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
            // Espacio para bajar el contenido interior
            const SizedBox(height: 8),
            // Contenido interior expandido y centrado
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // donut picture
                  GestureDetector(
                    onTap: () async {
                      int quantity = 1;
                      await showDialog(
                        context: context,
                        builder: (context) {
                          return StatefulBuilder(
                            builder: (context, setState) {
                              return AlertDialog(
                                title: Text('¿Cuántas donas quieres agregar?'),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Descripción de la dona según el sabor
                                    if (donutDescriptions[donutFlavor] != null) ...[
                                      Padding(
                                        padding: const EdgeInsets.only(bottom: 12.0),
                                        child: Text(
                                          donutDescriptions[donutFlavor]!,
                                          style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ],
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        IconButton(
                                          icon: Icon(Icons.remove),
                                          onPressed: () {
                                            if (quantity > 1) setState(() => quantity--);
                                          },
                                        ),
                                        Text('$quantity', style: TextStyle(fontSize: 20)),
                                        IconButton(
                                          icon: Icon(Icons.add),
                                          onPressed: () {
                                            setState(() => quantity++);
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text('Cancelar'),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      final cart = Provider.of<CartModel>(context, listen: false);
                                      for (int i = 0; i < quantity; i++) {
                                        cart.addItem(
                                          Donut(
                                            flavor: donutFlavor,
                                            price: double.tryParse(donutPrice) ?? 0,
                                            image: imageName,
                                            color: donutColor,
                                          ),
                                        );
                                      }
                                      Navigator.pop(context);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('$donutFlavor añadida al carrito')),
                                      );
                                    },
                                    child: Text('Agregar'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      );
                    },
                    child: Container(
                      height: 70,
                      child: Image.asset(imageName),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // donut flavor + brand
                  Column(
                    children: [
                      Text(
                        donutFlavor,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Dunkins',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // love icon + add button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.favorite, color: Colors.pink[400]),
                        IconButton(
                          icon: Icon(Icons.add, color: Colors.grey[800]),
                          onPressed: () {
                            final donut = Donut(
                              flavor: donutFlavor,
                              price: double.tryParse(donutPrice) ?? 0,
                              image: imageName,
                              color: donutColor,
                            );
                            Provider.of<CartModel>(context, listen: false).addItem(donut);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('$donutFlavor añadida al carrito')),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Descripciones de las donas según el sabor
  final Map<String, String> donutDescriptions = {
    'Strawberry': 'Dona glaseada con fresa natural y topping dulce.',
    'Chocolate': 'Dona cubierta de chocolate cremoso y chispas.',
    'Sugar': 'Dona clásica espolvoreada con azúcar.',
    'Grape covered': 'Dona con glaseado de uva y relleno suave.',
    'Choco chip': 'Dona con trozos de chocolate y glaseado.',
    'Choco cake': 'Dona tipo pastel de chocolate, esponjosa y rica.',
  };
}
