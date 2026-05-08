import 'package:flutter/material.dart';

class CheckboxPage extends StatefulWidget {
  const CheckboxPage({super.key});

  @override
  State<CheckboxPage> createState() => _CheckboxPageState();
}

class _CheckboxPageState extends State<CheckboxPage> {
  // Kondisi untuk Checkbox Dasar
  bool isCheckedBasic = false;

  // Kondisi untuk CheckboxListTile
  bool isCheckedTile = false;

  // Kondisi untuk Tri-State Checkbox (Bisa bernilai null)
  bool? checkboxState = null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 6 - CheckBox"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("1. CheckBox Dasar", style: TextStyle(fontWeight: FontWeight.bold)),
            Checkbox(
              value: isCheckedBasic,
              onChanged: (bool? value) {
                setState(() {
                  isCheckedBasic = value!; // Memperbarui UI setelah nilai berubah
                });
              },
            ),
            const Divider(),

            const Text("2. CheckboxListTile (Dengan Label)", style: TextStyle(fontWeight: FontWeight.bold)),
            CheckboxListTile(
              title: const Text("Setuju dengan syarat & ketentuan"),
              value: isCheckedTile,
              onChanged: (bool? value) {
                setState(() {
                  isCheckedTile = value!;
                });
              },
              controlAffinity: ListTileControlAffinity.leading, // Checkbox di sebelah kiri
              activeColor: Colors.deepPurple,
            ),
            const Divider(),

            const Text("3. Tri-State Checkbox (3 Kondisi)", style: TextStyle(fontWeight: FontWeight.bold)),
            Checkbox(
              value: checkboxState,
              tristate: true, // Mengaktifkan 3 state: true, false, null
              onChanged: (bool? value) {
                setState(() {
                  checkboxState = value;
                });
              },
            ),
            Text("Current State: ${checkboxState == true ? 'Checked' : checkboxState == false ? 'Unchecked' : 'Indeterminate (Null)'}"),
          ],
        ),
      ),
    );
  }
}