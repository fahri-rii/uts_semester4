import 'package:flutter/material.dart';

class Pertemuan1Page extends StatelessWidget {
  const Pertemuan1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pengenalan Android")),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          "Android adalah sistem operasi berbasis Linux...",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}