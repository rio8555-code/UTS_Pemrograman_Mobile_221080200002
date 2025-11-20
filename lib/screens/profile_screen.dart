import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold( // <-- Hapus 'const' di sini
      appBar: AppBar( // <-- Hapus 'const' di sini
        title: const Text('Profil Saya', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: const Center( // <-- Tambahkan 'const' untuk widget statis
        child: Text('Halaman Profil'),
      ),
    );
  }
}