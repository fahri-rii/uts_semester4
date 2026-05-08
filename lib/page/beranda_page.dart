import 'package:flutter/material.dart';
import 'package:uts/page/per1.dart'; 
import 'package:uts/page/per2.dart'; 
import 'package:uts/page/per3.dart';
import 'package:uts/page/per4.dart';
import 'package:uts/page/per5.dart';
import 'package:uts/page/per6.dart';
import 'package:uts/page/per7.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  final List<String> materi = const [
    "Pertemuan 1: Teori Pengenalan Android",
    "Pertemuan 2: Teori UI Widget",
    "Pertemuan 3: Activity Android",
    "Pertemuan 4: Praktek Toast & Alert Dialog",
    "Pertemuan 5: Praktek List View",
    "Pertemuan 6: Praktek Checkbox",
    "Pertemuan 7: Praktek Radio Button",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Beranda Materi"),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: materi.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue,
                child: Text("${index + 1}", style: const TextStyle(color: Colors.white)),
              ),
              title: Text(materi[index]),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {

                Widget targetPage;

                switch (index) {
                  case 0:
                    targetPage = const Pertemuan1Page();
                    break;
                  case 1:
                    targetPage = const Pertemuan2Page();
                    break;
                  case 2:
                    targetPage = const Pertemuan3Page();
                    break;
                  case 3:
                    targetPage = const Pertemuan4Page();
                    break;
                  case 4:
                    targetPage = const Pertemuan5Page();
                    break;
                  case 5:
                    targetPage = const CheckboxPage();
                    break;
                  case 6:
                    targetPage = const RadiobuttonPage();
                    break;
                  default:
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Detail untuk ${materi[index]} belum tersedia")),
                    );
                    return; 
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => targetPage),
                );
              },
            ),
          );
        },
      ),
    );
  }
}