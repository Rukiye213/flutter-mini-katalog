import 'package:flutter/material.dart';

import 'models/product.dart';
import 'screens/discover_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<Product> _cart = [];

  void _addToCart(Product p) {
    final exists = _cart.any((x) => x.id == p.id);
    if (!exists) {
      setState(() => _cart.add(p));
    }
  }

  void _removeFromCart(Product p) {
    setState(() => _cart.removeWhere((x) => x.id == p.id));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Catalog',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: DiscoverScreen(
        cart: _cart,
        onAddToCart: _addToCart,
        onRemoveFromCart: _removeFromCart,
      ),
    );
  }
}
