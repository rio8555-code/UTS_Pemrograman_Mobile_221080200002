import 'package:flutter/material.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold( // <-- Hapus 'const' di sini
      appBar: AppBar( // <-- Hapus 'const' di sini
        title: const Text('Wishlist', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: const Center( // <-- Tambahkan 'const' untuk widget statis
        child: Text('Halaman Daftar Keinginan (Wishlist)'),
      ),
    );
  }
}