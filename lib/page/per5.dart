import 'package:flutter/material.dart';

class Pertemuan5Page extends StatelessWidget {
  const Pertemuan5Page({super.key});

  // Data Tugas (Statis)
  final List<Map<String, String>> daftarTugas = const [
    {"judul": "Tugas 1", "isi": "Mempelajari instalasi Flutter dan pembuatan project pertama."},
    {"judul": "Tugas 2", "isi": "Mempraktekkan penggunaan widget dasar seperti Text, Icon, dan Button."},
    {"judul": "Tugas 3", "isi": "Belajar navigasi antar halaman menggunakan Navigator push dan pop."},
    {"judul": "Tugas 4", "isi": "Implementasi pesan interaktif dengan Toast dan Alert Dialog."},
    {"judul": "Tugas 5", "isi": "Membuat daftar data yang bisa di-scroll menggunakan ListView builder."},
    {"judul": "Tugas 6", "isi": "Menggunakan widget Checkbox untuk input pilihan boolean."},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Tugas"),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: daftarTugas.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const Icon(Icons.assignment_turned_in, color: Colors.blue),
              title: Text(
                daftarTugas[index]["judul"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: const Icon(Icons.keyboard_arrow_right),
              onTap: () {
                // Menampilkan penjelasan singkat saat diklik menggunakan Dialog
                _tampilkanPenjelasan(
                  context, 
                  daftarTugas[index]["judul"]!, 
                  daftarTugas[index]["isi"]!
                );
              },
            ),
          );
        },
      ),
    );
  }

  // Fungsi untuk menampilkan penjelasan
  void _tampilkanPenjelasan(BuildContext context, String judul, String penjelasan) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(judul),
        content: Text(penjelasan),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Selesai"),
          ),
        ],
      ),
    );
  }
}