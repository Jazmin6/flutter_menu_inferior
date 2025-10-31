import 'package:flutter/material.dart';
import 'package:flutter_menu_inferior/pages/home.dart';
import 'package:flutter_menu_inferior/pages/escuelas.dart';
import 'package:flutter_menu_inferior/pages/perfil.dart';
import 'package:flutter_menu_inferior/pages/settings.dart';
void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _paginaActual = 0;
  List<Widget> _paginas = [ Home(), Escuelas(), Perfil(), Settings(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        
        appBar: AppBar(
          title: const Text('Menu inferior'),
        ),
        
        body: _paginas[_paginaActual],
        bottomNavigationBar: BottomNavigationBar(

          onTap: (index){
            setState(() {
              _paginaActual = index;
            });
          },

          currentIndex: _paginaActual,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
              backgroundColor: Colors.pinkAccent
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.school),
              label: 'Escuelas',
              backgroundColor: Colors.blue
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
              backgroundColor: Colors.purpleAccent
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
              backgroundColor: Colors.grey
            ),
          ],
        ),
      ),
    );
  }
}