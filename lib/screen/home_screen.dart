import 'package:flutter/material.dart';
import 'package:widgetnlayout/form/login_form.dart';
import 'package:widgetnlayout/screen/setting_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const Center(child: Text('Home')),
    const Center(child: Text('Setting')),
    const Center(child: Text('Account')),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _navigateToSetting() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const settingsPage()),
    );
  } 
  void _navigateToLogout() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("zymvn")),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color:  Colors.deepPurple),
              child: Text("Navigation Menu", style: TextStyle(color: Colors.white, fontSize: 20),),
            ),
            ListTile(
              leading:Icon(Icons.info),
              title: Text("Settings"),
              onTap: (){
                Navigator.pop(context);
                _navigateToSetting();
              } 
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text ("Logout"),
              onTap: (){
                Navigator.pop(context);
                _navigateToLogout();
              },
            )
          ],
        ),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.deepPurple,
        items: const[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
          BottomNavigationBarItem(icon: Icon(Icons.account_box), label: "Account"),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToSetting,
        child: Icon(Icons.navigate_next),
        ),
    );
  }
}
