import 'package:flutter/material.dart';

void main() {
  runApp(const MyClass());
}

class MyClass extends StatelessWidget {
  const MyClass({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(), // Kita panggil class HomeScreen di sini
    );
  }
}

// Class baru khusus untuk halaman utama
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tugas Mobile Azriel',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple, // Ganti warna biar lebih premium
        centerTitle: true,
        elevation: 8, // Ngasih efek bayangan di bawah AppBar
        shadowColor: Colors.purpleAccent,
      ),
      // 1. BACKGROUND GRADIENT
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple, Colors.pinkAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            // 2. CARD WIDGET (Kartu pembungkus)
            child: Card(
            elevation: 10,
            color: Colors.white.withValues(alpha: 0.9), // Warna kartu agak transparan dikit
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20), // Bikin ujung kartu melengkung
            ),
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min, // Biar tinggi kartu menyesuaikan isinya
                children: [
                  // Gambar GIF yang ujungnya dilengkungkan (ClipRRect)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.network(
                      'https://media.giphy.com/media/xT0xezQGU5xCDJuCPe/giphy.gif',
                      width: 200,
                      height: 200,
                      fit: BoxFit.cover,
                      semanticLabel: 'Gambar animasi pembuka',
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) {
                          return child;
                        }
                        return const SizedBox(
                          width: 200,
                          height: 200,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox(
                          width: 200,
                          height: 200,
                          child: Center(
                            child: Icon(
                              Icons.broken_image,
                              size: 48,
                              semanticLabel: 'Gambar tidak dapat dimuat',
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20), 
                  
                  const Text(
                    'KING INDO',
                    style: TextStyle(
                      fontSize: 32, 
                      fontWeight: FontWeight.bold, 
                      color: Colors.black87, 
                    ),
                  ),
                  const SizedBox(height: 10),

                  // 3. ROW & ICONS (Nyusun ikon menyamping)
                  const ExcludeSemantics(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.star, color: Color(0xFFBF360C), size: 30),
                        SizedBox(width: 10),
                        Icon(Icons.verified, color: Colors.blue, size: 30),
                        SizedBox(width: 10),
                        Icon(
                          Icons.local_fire_department,
                          color: Colors.red,
                          size: 30,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25), 
                  
                  // 4. TOMBOL DENGAN ICON DAN SNACKBAR (POP-UP)
                  ElevatedButton.icon(
                    onPressed: () {
                      // Ini kodingan untuk memunculkan notifikasi pop-up di layar HP
                      final messenger = ScaffoldMessenger.of(context);
                      messenger.hideCurrentSnackBar();
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(
                            'Menyala Abangkuuu! 🔥', 
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
                          ),
                          backgroundColor: Colors.green.shade800,
                          behavior: SnackBarBehavior.floating, // Biar pop-up nya melayang
                        ),
                      );
                    },
                    icon: const Icon(Icons.rocket_launch), // Nambahin ikon roket di tombol
                    label: const Text(
                      'GAS BANG!',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple, 
                      foregroundColor: Colors.white, 
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30), // Bikin tombol bulat
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ),
          ),
        ),
      ),
    );
  }
}