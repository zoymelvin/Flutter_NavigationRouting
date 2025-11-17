import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:widgetnlayout/form/login_form.dart';
import 'package:widgetnlayout/widgets/custom_button.dart'; 

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {

  final _formKey = GlobalKey<FormState>();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title : Text (
          'Form Registrasi',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 20,
            ),
          ),
        backgroundColor: Colors.blue[800],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child : Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration:InputDecoration(
                  labelText: 'Username',
                  hintText: 'Masukkan Username',
                  border: OutlineInputBorder(),
                ),
              validator: (value) {
                if (value == null || value.isEmpty){
                  return 'Harap isi Username anda';
                }
                return null;
                },
              ),
              SizedBox(height: 16),

              TextFormField(
                decoration: InputDecoration(
                  labelText: 'email',
                  hintText: 'Masukkan Email anda',
                  border: OutlineInputBorder(),
                ),
                validator: (value){
                  if (value == null || value.isEmpty){
                    return 'Harap isi email anda';
                  }
                  if (!value.contains('@')){
                    return 'Email tidak valid harus menggunakan "@"';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  hintText: 'Masukkan Password anda',
                  border: OutlineInputBorder(), 
                ),
                validator: (value){
                  if (value == null || value.isEmpty){
                    return 'Harap masukkan Password anda';
                  }
                  if (!value.contains(RegExp(r'[A-Z]'))){
                    return 'Password harus ada Huruf besar "ABC"';
                  }
                  if (!value.contains(RegExp(r'[0-9]'))){
                    return 'Password harus ada angka';
                  }
                  return null;
                }
              ),

              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CustomButton(
                    text: 'Reset',
                    icon: Icons.star,
                    onPressed: () {
                      _formKey.currentState!.reset();
                    } 
                    ),
                    SizedBox(width: 35),
                  ElevatedButton(
                    child: Text('Submit'),
                    onPressed: () {
                      if (_formKey.currentState!.validate()){
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Registrasi Berhasil!')),
                          );

                          Navigator.push(
                            context, MaterialPageRoute(builder: (context) => LoginPage()),
                            );

                      
                      }else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content : Text ('Harap isi data dengan benar')),
                        );
                      }
                    },
                  ),
                  SizedBox(width: 12),        
                ],
              )
            ],
          ),
        )
      )
    );
  }
}