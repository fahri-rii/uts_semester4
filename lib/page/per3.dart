import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class Pertemuan3Page extends StatefulWidget {
  const Pertemuan3Page({super.key});

  @override
  State<Pertemuan3Page> createState() => _Pertemuan3PageState();
}

class _Pertemuan3PageState extends State<Pertemuan3Page> {
  // Indeks halaman saat ini
  var _currentIndex = 0;

  final List<Widget> _pages = [
    Container(color: Colors.red),
    Container(color: Colors.blueAccent),
    Container(color: Colors.blueGrey),
    Container(color: Colors.grey),
    Container(color: Colors.greenAccent),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertemuan 3'),
        backgroundColor: Colors.blue,
      ),
      // Menampilkan halaman berdasarkan indeks yang dipilih
      body: _pages[_currentIndex],
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: [
          /// Beranda
          SalomonBottomBarItem(
            icon: const Icon(Icons.home),
            title: const Text("Beranda"),
            selectedColor: Colors.red,
          ),

          /// Kalendar
          SalomonBottomBarItem(
            icon: const Icon(Icons.calendar_month),
            title: const Text("Kalendar"),
            selectedColor: Colors.blueAccent,
          ),

          /// Maps
          SalomonBottomBarItem(
            icon: const Icon(Icons.approval_rounded),
            title: const Text("Maps"),
            selectedColor: Colors.blueGrey,
          ),

          /// Search
          SalomonBottomBarItem(
            icon: const Icon(Icons.search),
            title: const Text("Search"),
            selectedColor: Colors.grey,
          ),

          /// Profile
          SalomonBottomBarItem(
            icon: const Icon(Icons.person),
            title: const Text("Profile"),
            selectedColor: Colors.greenAccent,
          ),
        ],
      ),
    );
  }
}