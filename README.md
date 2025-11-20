Penjelasan Widget dalam Proyek Flutter (MyShop Mini)
Arsitektur aplikasi Flutter Anda dibangun di atas kombinasi widget struktural, layout, dan visual untuk menciptakan pengalaman pengguna yang mulus, terutama dalam navigasi dan tampilan data bergulir.

1. Widget Struktur dan Fondasi
    MaterialApp: Ini adalah root widget yang membungkus seluruh aplikasi Anda. Fungsinya adalah menyediakan fitur dasar desain Material Google, seperti tema global (misalnya ThemeData), navigasi, dan widget awal (home). Tanpa ini, widget desain Material lainnya (seperti Scaffold, AppBar, dll.) tidak akan berfungsi dengan benar.

    Scaffold: Widget ini bertindak sebagai kerangka (rangka) dari sebuah halaman atau layar. Fungsinya untuk menyediakan slot untuk elemen standar seperti AppBar (kepala halaman), body (konten utama), dan BottomNavigationBar (tombol navigasi bawah).

    StatelessWidget: Ini adalah kelas dasar untuk widget yang tidak memerlukan data internal yang berubah (immutable). Digunakan untuk widget seperti HomeScreenContent, CategoryCard, dan ProductCard yang tampilannya hanya bergantung pada data yang diberikan dari luar melalui constructor.

    StatefulWidget: Ini adalah kelas dasar untuk widget yang memiliki state (data internal yang dapat berubah) dan dapat memicu rebuild (pembaruan tampilan) melalui pemanggilan setState(). Digunakan pada root widget seperti MyApp atau HomeNavigator (jika digunakan) untuk mengelola data keranjang belanja yang dinamis.

2. Widget Tata Letak Khusus (Scrolling dan Layout Kompleks)
Proyek ini menggunakan widget Sliver (bagian dari CustomScrollView) untuk membuat tampilan Home Screen yang kompleks dan performa tinggi:

    ustomScrollView: Merupakan widget utama untuk menggabungkan beberapa efek scrolling yang berbeda dalam satu tampilan. Ini memungkinkan App Bar dan daftar konten di bawahnya digulir secara serentak.

    SliverAppBar: Ini adalah versi khusus dari AppBar yang dirancang untuk bekerja di dalam CustomScrollView. Fungsinya adalah menciptakan header yang fleksibel, yang dapat berekspansi (menjadi besar) dan collapse (menjadi kecil/tetap) saat pengguna menggulir halaman.

    SliverToBoxAdapter: Digunakan sebagai adaptor untuk memasukkan widget non-Sliver biasa (seperti Container, Padding, atau Text) ke dalam daftar widget CustomScrollView.

    SliverPadding: Mirip dengan widget Padding standar, tetapi dioptimalkan untuk diterapkan pada elemen Sliver (seperti SliverGrid), memastikan padding ikut berperilaku sesuai dengan proses scrolling.

    SliverGrid & GridView.builder: Keduanya digunakan untuk menampilkan daftar item dalam format kisi (grid). SliverGrid digunakan di Home Screen (di dalam CustomScrollView), sementara GridView.builder (di ProductListScreen) digunakan untuk membuat daftar produk dalam dua kolom secara efisien, hanya membangun widget yang terlihat di layar.

3. Widget Visual dan Konten
Container: Salah satu widget yang paling sering digunakan. Fungsinya untuk tujuan penataan visual dan dekorasi. Anda menggunakannya untuk memberikan warna, padding, margin, bentuk tepi (dengan borderRadius), dan bayangan (boxShadow) pada elemen-elemen seperti Promo Banner dan ProductCard.

    Column dan Row: Kedua widget ini sangat mendasar untuk menyusun elemen secara vertikal (Column) atau horizontal (Row). Digunakan di setiap kartu dan screen untuk menempatkan judul, ikon, dan harga dalam tata letak yang terstruktur.

    Stack dan Positioned: Digunakan untuk menumpuk widget di atas satu sama lain. Di CategoryCard dan Promo Banner, ini digunakan untuk menempatkan lingkaran dekoratif buram (Positioned) di belakang konten utama, menciptakan kedalaman visual.

    Text: Digunakan untuk menampilkan semua string teks, mulai dari nama produk, harga, judul header, hingga deskripsi, dengan kemampuan kustomisasi melalui properti TextStyle.

    Icon: Digunakan untuk menampilkan simbol visual dari set ikon Material, seperti ikon kategori, ikon produk (misalnya Icons.rice_bowl), dan ikon navigasi.

4. Widget Interaksi
GestureDetector: Widget ini mendeteksi interaksi pengguna seperti sentuhan (ketukan). Fungsinya di sini adalah membuat CategoryCard dan ProductCard dapat diklik. Ketika diklik, ia memicu navigasi (onTap).

    ElevatedButton: Digunakan di ProductDetailScreen sebagai tombol "Tambah ke Keranjang". Ini adalah tombol desain Material yang memberikan umpan balik visual ketika ditekan dan menonjol karena efek bayangannya.

    Navigator: Sistem navigasi inti Flutter. Fungsi utama Navigator.push adalah memindahkan pengguna ke layar baru (misalnya dari daftar produk ke detail produk), sementara Navigator.pop digunakan untuk kembali ke layar sebelumnya.

    ScaffoldMessenger dan SnackBar: Digunakan bersama-sama di ProductDetailScreen. SnackBar adalah pesan kecil yang muncul sebentar dari bawah layar, fungsinya adalah memberikan umpan balik cepat kepada pengguna, misalnya konfirmasi "Produk telah ditambahkan ke keranjang!".