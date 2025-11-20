import 'package:flutter/material.dart';
import '../models/data.dart';
import '../main.dart'; // Digunakan untuk tipe alias AddToCartCallback

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  final Color color;
  final AddToCartCallback addToCartCallback;
  
  const ProductDetailScreen({
    Key? key,
    required this.product,
    required this.color,
    required this.addToCartCallback,
  }) : super(key: key);

  // Helper method untuk format harga ke Rupiah
  String _formatPrice(int price) {
    return 'Rp ${price.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      
      // ===================================
      // 1. APP BAR
      // ===================================
      appBar: AppBar(
        backgroundColor: color, // Warna AppBar sesuai produk
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.favorite_border, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.share, color: Colors.white),
          ),
        ],
      ),
      
      // ===================================
      // 2. BODY
      // ===================================
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Header (Area Ikon Produk)
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Center(
                child: Icon(product.icon, size: 120, color: Colors.white),
              ),
            ),

            // Product Details
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama Produk
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3436),
                    ),
                  ),
                  const SizedBox(height: 10),
                  
                  // Rating dan Terjual
                  Row(
                    children: [
                      const Icon(Icons.star, size: 20, color: Color(0xFFFFA726)),
                      const SizedBox(width: 4),
                      Text(
                        '${product.rating}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D3436),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '(${product.sold} terjual)',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF95A5A6),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 30),

                  // Deskripsi
                  const Text(
                    'Deskripsi Produk',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3436),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Ini adalah deskripsi detail produk. Produk ini dibuat dengan bahan terbaik dan memiliki kualitas premium. Cocok untuk kebutuhan harian Anda atau sebagai hadiah spesial.',
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Color(0xFF636E72),
                    ),
                  ),
                  const Divider(height: 30),

                  // Fitur Unggulan (Contoh placeholder)
                  const Text(
                    'Fitur Utama',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3436),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildFeature(Icons.check_circle_outline, 'Kualitas Premium', color),
                  _buildFeature(Icons.fastfood, 'Siap Kirim Cepat', color),
                  _buildFeature(Icons.verified_user, 'Garansi Resmi 1 Tahun', color),
                ],
              ),
            ),
          ],
        ),
      ),
      
      // ===================================
      // 3. BOTTOM NAVIGATION BAR (HARGA & TOMBOL)
      // ===================================
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Harga
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Harga Total:',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF636E72),
                  ),
                ),
                Text(
                  _formatPrice(product.price),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            
            // Tombol Tambah ke Keranjang
            ElevatedButton.icon(
              onPressed: () {
                // Panggil callback untuk menambahkan produk ke keranjang
                const int quantity = 1; 
                addToCartCallback(product, quantity); 

                // Tampilkan Snackbar notifikasi (seperti yang disarankan sebelumnya)
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${product.name} ditambahkan ke keranjang!'),
                    backgroundColor: color,
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
                
                // Kembali ke halaman sebelumnya
                Navigator.pop(context);
              },
              icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
              label: const Text(
                'Tambah ke Keranjang',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  // Widget helper untuk menampilkan fitur produk
  Widget _buildFeature(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: color),
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF636E72),
            ),
          ),
        ],
      ),
    );
  }
}