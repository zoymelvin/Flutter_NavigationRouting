// 1. Jangan lupa import library material.dart
import 'package:flutter/material.dart';

// 2. Buat sebuah class, misalnya 'MyValidationForm'
class MyValidationForm extends StatelessWidget {
  // 3. Pindahkan _formKey ke dalam class
  // (Jika pakai StatefulWidget, pindahkan ke class State)
  final _formKey = GlobalKey<FormState>();

  MyValidationForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 4. Kembalikan (return) widget Form kamu dari dalam method 'build'
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            decoration: InputDecoration(labelText: 'Email'),
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your email';
              }
              return null;
            },
            onSaved: (value) {
              // Save the value to a variable or controller
            },
          ),
        ],
      ),
    );
  }
}