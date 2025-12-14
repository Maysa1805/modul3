import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/// =================================
/// APLIKASI UTAMA
/// =================================
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alignment',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Alignment'),
        ),

        /// =====================================================
        /// GANTI BAGIAN body DI BAWAH SESUAI LANGKAH YANG DICOBA
        /// =====================================================

        // ================================
        // LANGKAH 4, 5, 6, 8, 9 (ROW)
        // ================================
        body: Center(
          child: Row(
            // ---- mainAxisSize ----
            // MainAxisSize.max,
            // MainAxisSize.min,
            mainAxisSize: MainAxisSize.max,

            // ---- mainAxisAlignment ----
            // start, center, end,
            // spaceBetween, spaceAround, spaceEvenly
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            // ---- crossAxisAlignment ----
            // start, center, end, stretch, baseline
            crossAxisAlignment: CrossAxisAlignment.center,
            // textBaseline: TextBaseline.alphabetic, // aktifkan jika pakai baseline

            children: const [
              KotakBiruJempolKecil(),
              KotakBiruJempol(),
              KotakBiruJempolKecil(),
            ],
          ),
        ),

        /*
        // ================================
        // LANGKAH 7 (COLUMN)
        // ================================
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: const [
              KotakBiruJempolKecil(),
              SizedBox(height: 20),
              KotakBiruJempol(),
              SizedBox(height: 20),
              KotakBiruJempolKecil(),
            ],
          ),
        ),
        */

        /*
        // ================================
        // LANGKAH 9 (e) & (f) – TEXT BASELINE
        // ================================
        body: const Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'Suhu:',
                style: TextStyle(fontSize: 30),
              ),
              Text(
                '25°C',
                style: TextStyle(fontSize: 75),
              ),
              Icon(
                Icons.sunny,
                color: Colors.amber,
                size: 45,
              ),
            ],
          ),
        ),
        */
      ),
    );
  }
}

/// =================================
/// LANGKAH 2 - WIDGET KUSTOM
/// =================================
class KotakBiruJempol extends StatelessWidget {
  const KotakBiruJempol({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.blue,
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.thumb_up,
        color: Colors.white,
        size: 40,
      ),
    );
  }
}

/// =================================
/// LANGKAH 3 - WIDGET KUSTOM KECIL
/// =================================
class KotakBiruJempolKecil extends StatelessWidget {
  const KotakBiruJempolKecil({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75,
      height: 75,
      decoration: BoxDecoration(
        color: Colors.blue,
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.thumb_up,
        color: Colors.white,
        size: 40,
      ),
    );
  }
}
