import 'package:flutter/material.dart';
import 'package:cherry_toast/cherry_toast.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class Pertemuan4Page extends StatefulWidget {
  const Pertemuan4Page({super.key});

  @override
  State<Pertemuan4Page> createState() => _Pertemuan4PageState();
}

class _Pertemuan4PageState extends State<Pertemuan4Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text("Pertemuan 4"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Tombol Submit dengan Konfirmasi & CherryToast Sukses
            _buildCustomButton(
              text: "Submit",
              color: Colors.green,
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  assetImagepath: AnimatedImage.confirm,
                  buttonsColor: Colors.green,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText("Apakah kamu ingin menambahkan data"),
                  onConfirmButtonPressed: (ctx) {
                    CherryToast.success(
                      inheritThemeColors: true,
                      title: const Text("Berhasil menambahkan data!"),
                      borderRadius: 0,
                    ).show(context);
                    Navigator.pop(context);
                  },
                );
              },
            ),
            const SizedBox(height: 10),

            // Tombol Delete dengan Konfirmasi & CherryToast Peringatan
            _buildCustomButton(
              text: "Delete",
              color: Colors.red,
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  assetImagepath: AnimatedImage.warning,
                  buttonsColor: Colors.green,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText("Apakah kamu ingin menghapus data"),
                  onConfirmButtonPressed: (ctx) {
                    CherryToast.success(
                      inheritThemeColors: true,
                      title: const Text("Berhasil menghapus data!"),
                      borderRadius: 0,
                    ).show(context);
                    Navigator.pop(context);
                  },
                );
              },
            ),
            const SizedBox(height: 10),

            // Tombol Show Dialog (Standard AlertDialog)
            _buildCustomButton(
              text: "Show Dialog",
              color: Colors.grey,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("AlertDialog"),
                    content: const Text("Ini Alert Dialog"),
                    contentPadding: const EdgeInsets.all(20),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text("Tutup"),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomButton({required String text, required Color color, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        width: 120,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.normal,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}