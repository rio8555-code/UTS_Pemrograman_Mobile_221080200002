// lib/main.dart

import 'package:flutter/material.dart';
import 'models/data.dart'; // Pastikan ini mengacu ke file data yang benar
import 'screens/home_navigator.dart';

void main() {
  runApp(const MyApp());
}

// Definisikan tipe alias (dapat juga diletakkan di models/data.dart)
typedef AddToCartCallback = void Function(Product product, int quantity);
typedef UpdateCartCallback = void Function(CartItem item, int newQuantity);
typedef CheckoutCallback = void Function();

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Keranjang Belanja Global (Selalu inisialisasi dengan list kosong, bukan null)
  final List<CartItem> _cartItems = []; 
  // ... (Metode _addToCart, _updateCartItem, _checkout sama seperti sebelumnya)

  void _addToCart(Product product, int quantity) {
    setState(() {
      final index = _cartItems.indexWhere((item) => item.product.name == product.name);
      if (index != -1) {
        _cartItems[index].quantity += quantity;
      } else {
        _cartItems.add(CartItem(product: product, quantity: quantity));
      }
    });
  }

  void _updateCartItem(CartItem item, int newQuantity) {
    setState(() {
      if (newQuantity <= 0) {
        _cartItems.remove(item);
      } else {
        item.quantity = newQuantity;
      }
    });
  }

  void _checkout() {
      setState(() {
          _cartItems.clear();
      });
  }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShop Mini',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        fontFamily: 'Poppins',
        useMaterial3: true,
      ),
      // Meneruskan data keranjang dan method ke HomeNavigator HANYA DI SINI
      home: HomeNavigator(
        cartItems: _cartItems,
        addToCartCallback: _addToCart,
        updateCartCallback: _updateCartItem,
        checkoutCallback: _checkout,
      ),
    );
  }
}