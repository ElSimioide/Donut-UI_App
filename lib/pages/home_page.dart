// home_page.dart - Pantalla principal con tabs y diseño llamativo
import 'package:flutter/material.dart';
import 'package:DonutApp/tab/burger_tab.dart';
import 'package:DonutApp/tab/donut_tab.dart';
import 'package:DonutApp/tab/pancake_tab.dart';
import 'package:DonutApp/tab/pizza_tab.dart';
import 'package:DonutApp/tab/smoothie_tab.dart';
import 'package:DonutApp/util/my_tab.dart';
import 'cart_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Lista de tabs de comida
  List<Widget> myTabs = const [
    MyTab(iconPath: 'lib/Icons/donut.png'),
    MyTab(iconPath: 'lib/Icons/burger.png'),
    MyTab(iconPath: 'lib/Icons/smoothie.png'),
    MyTab(iconPath: 'lib/Icons/pancakes.png'),
    MyTab(iconPath: 'lib/Icons/pizza.png'),
  ];  

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: myTabs.length,
      child: Scaffold(
        // AppBar con nombre de la app y diseño pastel
        appBar: AppBar (
          backgroundColor: const Color(0xFFFFC1CC),
          elevation: 0,
          centerTitle: true,
          title: Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              'Bocadito',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 32,
                color: Colors.brown[700],
                letterSpacing: 2,
                shadows: [
                  Shadow(
                    color: Colors.brown.withOpacity(0.2),
                    blurRadius: 8,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
            ),
          ),
          leading: Padding(
            padding: const EdgeInsets.only(left: 24.0),
            child: IconButton(
              icon: Icon(
                Icons.menu,
                color: Colors.brown[700],
                size: 36,
              ),
              onPressed: () {},
            )
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: IconButton(
                icon: Icon(
                  Icons.person,
                  color: Colors.brown[700],
                  size: 36,
                ),
                onPressed: () {},
              ),
            ),
          ],
        ),
        // Fondo con gradiente pastel
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFFFF1C1),
                Color(0xFFFFC1CC),
                Color(0xFFE1C1FF),
              ],
            ),
          ),
          child: Column(
            children: [
              // Encabezado y botón de carrito
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 36.0, vertical: 18),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.fastfood, color: Color(0xFFD7BFAE), size: 28),
                        SizedBox(width: 8),
                        Text(
                          "¡Elige tu antojo!",
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFFB47B4E)),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const CartPage()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.brown.shade200, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.brown.withOpacity(0.08),
                              blurRadius: 8,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.shopping_cart,
                          color: Colors.brown[400],
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              // Tab bar de categorías
              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(16),
                ),
                margin: const EdgeInsets.symmetric(horizontal: 24),
                child: TabBar(
                  indicator: BoxDecoration(
                    color: Color(0xFFFFC1CC),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  labelColor: Colors.brown[700],
                  unselectedLabelColor: Colors.brown[300],
                  tabs: myTabs,
                ),
              ),
              // Contenido de cada tab
              Expanded(
                child: TabBarView(
                  children: [
                    DonutTab(),
                    BurgerTab(),
                    SmoothieTab(),
                    PancakeTab(),
                    PizzaTab(),
                  ]
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}