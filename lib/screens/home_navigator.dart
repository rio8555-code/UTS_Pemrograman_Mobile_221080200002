import 'package:flutter/material.dart';
import '../models/data.dart';
import '../main.dart'; // Import tipe alias

import 'home_screen.dart';
import 'wishlist_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class HomeNavigator extends StatefulWidget {
  final List<CartItem> cartItems;
  final AddToCartCallback addToCartCallback;
  final UpdateCartCallback updateCartCallback;
  final CheckoutCallback checkoutCallback;

  const HomeNavigator({
    Key? key,
    required this.cartItems, // <-- WAJIB ADA
    required this.addToCartCallback, // <-- WAJIB ADA
    required this.updateCartCallback, // <-- WAJIB ADA
    required this.checkoutCallback, // <-- WAJIB ADA
  }) : super(key: key);

  @override
  State<HomeNavigator> createState() => _HomeNavigatorState();
}

class _HomeNavigatorState extends State<HomeNavigator> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Daftar screens yang akan ditampilkan di bottom bar
    final List<Widget> widgetOptions = <Widget>[
      // Home Screen perlu callback untuk diteruskan ke ProductDetailScreen
      HomeScreenContent(addToCartCallback: widget.addToCartCallback), 
      const WishlistScreen(),
      CartScreen(
        cartItems: widget.cartItems,
        updateCartCallback: widget.updateCartCallback,
        checkoutCallback: widget.checkoutCallback,
      ),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: widgetOptions.elementAt(_selectedIndex), 
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped, 
        selectedItemColor: const Color(0xFF667EEA),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}