import 'package:flutter/material.dart';

// 1. Tambahkan parameter (input) di sini
Widget myContainer(String textDidalam) {
  return Container(
    width: 300,
    height: 100,
    padding: EdgeInsets.all(10),
    margin: EdgeInsets.all(10),
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      // 2. Tambahkan properti 'border' untuk garis pinggir
      border: Border.all(
        color: Colors.black, // Warna garis
        width: 1.0,          // Ketebalan garis
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black26,
          blurRadius: 4.0,
          offset: Offset(2, 2),
        ),
      ],
    ),
    // 3. Gunakan parameter tadi di sini
    child: Text(textDidalam),
  );
}
