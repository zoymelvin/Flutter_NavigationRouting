import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:widgetnlayout/form/registration_form.dart';
import 'package:widgetnlayout/screen/home_screen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
} 

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Form Login',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.blue[800],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              SizedBox(height: 20),
              Image.asset(
                'assets/image/zoymelvin.png',
                height: 150,
              ),
              SizedBox(height: 30),

              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Username',
                  hintText: 'Masukkan Username',
                  border: OutlineInputBorder(), 
                ),
                validator: (value){
                  if (value == null || value.isEmpty){
                    return 'Harap isi Username anda';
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
                      return 'Masukkan Password anda';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),

                ElevatedButton(
                  onPressed: (){ Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>RegistrationPage()),
                    );
                  },
                  child: Text("Back To Register Page"),

                ),
                
                ElevatedButton(
                  onPressed: (){ Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>HomeScreen()),
                    );
                  },
                  child: Text("Login"),

                ),
              
            ],
          ),
          )
      ),
    );
  }
}