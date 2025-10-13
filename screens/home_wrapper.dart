import 'package:flutter/material.dart';
import 'home_and_selection_screen.dart';  // HomeScreen ve SelectionScreen'in birleştiği dosya

class HomeWrapper extends StatefulWidget {
  @override
  _HomeWrapperState createState() => _HomeWrapperState();
}

class _HomeWrapperState extends State<HomeWrapper> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomeAndSelectionScreen(),  // HomeScreen ve SelectionScreen'i içeren sayfa
    // Diğer sayfaları buraya ekleyebilirsiniz
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Ana Sayfa'),
          BottomNavigationBarItem(icon: Icon(Icons.directions_car), label: 'Araç Seçimi'),
        ],
      ),
    );
  }
}
