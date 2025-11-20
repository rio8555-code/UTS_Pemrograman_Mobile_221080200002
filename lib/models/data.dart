import 'package:flutter/material.dart';

// ===== DATA MODELS =====
class Category {
  final String name;
  final IconData icon;
  final Color color;
  final List<Color> gradient;
  final List<Product> products;

  // Menggunakan const constructor untuk optimasi
  const Category({
    required this.name,
    required this.icon,
    required this.color,
    required this.gradient,
    required this.products,
  });
}

class Product {
  final String name;
  final int price;
  final IconData icon;
  final double rating;
  final int sold;
  final Color color; // Warna untuk ikon dan tampilan

  // Menggunakan const constructor untuk optimasi
  const Product({
    required this.name,
    required this.price,
    required this.icon,
    required this.rating,
    required this.sold,
    required this.color,
  });
}

class CartItem {
  final Product product;
  int quantity;
  
  // CartItem tidak bisa const karena quantity akan diubah (bukan final)
  CartItem({required this.product, this.quantity = 1});

  // Getter untuk total harga item ini
  int get totalPrice => product.price * quantity;
}

// ===== DUMMY DATA (Variabel global) =====
final List<Category> categories = [
  // Data Makanan
  Category(
    name: 'Makanan',
    icon: Icons.restaurant_menu,
    color: const Color(0xFFFF6B6B),
    gradient: const [Color(0xFFFF6B6B), Color(0xFFFF8E53)], // Ditambah const
    products: const [ // Ditambah const
      Product(
        name: 'Nasi Goreng',
        price: 25000,
        icon: Icons.rice_bowl,
        rating: 4.5,
        sold: 150,
        color: Color(0xFFFF6B6B),
      ),
      Product(
        name: 'Mie Ayam',
        price: 20000,
        icon: Icons.ramen_dining,
        rating: 4.8,
        sold: 200,
        color: Color(0xFFFF6B6B),
      ),
      Product(
        name: 'Sate Ayam',
        price: 30000,
        icon: Icons.kebab_dining,
        rating: 4.7,
        sold: 180,
        color: Color(0xFFFF6B6B),
      ),
    ],
  ),
  // Data Minuman
  Category(
    name: 'Minuman',
    icon: Icons.local_cafe,
    color: const Color(0xFF4ECDC4),
    gradient: const [Color(0xFF4ECDC4), Color(0xFF44A08D)], // Ditambah const
    products: const [ // Ditambah const
      Product(
        name: 'Es Teh',
        price: 5000,
        icon: Icons.local_drink,
        rating: 4.3,
        sold: 500,
        color: Color(0xFF4ECDC4),
      ),
      Product(
        name: 'Kopi Latte',
        price: 15000,
        icon: Icons.coffee,
        rating: 4.7,
        sold: 350,
        color: Color(0xFF4ECDC4),
      ),
      Product(
        name: 'Jus Jeruk',
        price: 12000,
        icon: Icons.emoji_food_beverage,
        rating: 4.5,
        sold: 280,
        color: Color(0xFF4ECDC4),
      ),
    ],
  ),
  // Data Elektronik
  Category(
    name: 'Elektronik',
    icon: Icons.devices,
    color: const Color(0xFF6C5CE7),
    gradient: const [Color(0xFF6C5CE7), Color(0xFFA29BFE)], // Ditambah const
    products: const [ // Ditambah const
      Product(
        name: 'Smartphone Pro',
        price: 3000000,
        icon: Icons.phone_android,
        rating: 4.8,
        sold: 85,
        color: Color(0xFF6C5CE7),
      ),
      Product(
        name: 'Laptop Gaming',
        price: 8000000,
        icon: Icons.laptop,
        rating: 4.9,
        sold: 45,
        color: Color(0xFF6C5CE7),
      ),
      Product(
        name: 'Headphone ANC',
        price: 500000,
        icon: Icons.headphones,
        rating: 4.7,
        sold: 150,
        color: Color(0xFF6C5CE7),
      ),
    ],
  ),
];