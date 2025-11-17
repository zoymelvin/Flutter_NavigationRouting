import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  // 1. Properti yang kita butuhkan
  final String text; // Teks di dalam tombol (misal: "Reset")
  final IconData icon; // Ikon yang mau dipakai (misal: Icons.star)
  final VoidCallback onPressed; // Fungsi yang dijalankan saat diklik

  // 2. Constructor - untuk menerima data saat widget ini dipanggil
  const CustomButton({
    Key? key,
    required this.text,
    required this.icon,
    required this.onPressed,
  }) : super(key: key);

 @override
Widget build(BuildContext context) {
  return ElevatedButton.icon(
    // A. Mengambil fungsi 'onPressed' dari constructor
    onPressed: onPressed, 
    
    // B. Mengambil data 'icon' dari constructor dan menampilkannya
    icon: Icon(
      icon,
      size: 18, // (Opsional) Atur ukuran icon
    ), 
    
    // C. Mengambil data 'text' dari constructor dan menampilkannya
    label: Text(text), 
    
    // D. Ini adalah bagian "curve" / lengkungan
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(
        // Atur radius lengkungannya di sini
        borderRadius: BorderRadius.circular(12.0), 
      ),
      // (Opsional) Atur padding di dalam tombol
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    ),
  );
}
}