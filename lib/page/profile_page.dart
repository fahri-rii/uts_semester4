import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Image / Banner
            Container(
              height: 200,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1550684848-fac1c5b4e853'), 
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Profile Picture (Avatar)
            Transform.translate(
              offset: const Offset(0, -50),
              child: const CircleAvatar(
                radius: 65,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage('https://images.unsplash.com/photo-1777047023610-570a81998609?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'), 
                ),
              ),
            ),
            // User Basic Info
            const Text(
              "Mohamad Fachri", 
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const Text("South Tangerang, Indonesia", style: TextStyle(color: Colors.grey)),
            const Text(
              "Information System",
              style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 25),
            // Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatColumn("NIM", "241011700554"),
                _buildStatColumn("Kelas", "02SIFP009"),
              ],
            ),
            const SizedBox(height: 25),
            // Button Lihat Selengkapnya
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  side: const BorderSide(color: Colors.blueAccent),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: () => setState(() => _isExpanded = !_isExpanded),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(_isExpanded ? Icons.expand_less : Icons.expand_more, color: Colors.blueAccent),
                    Text(_isExpanded ? " Tutup" : " Lihat Selengkapnya", 
                         style: const TextStyle(color: Colors.blueAccent)),
                  ],
                ),
              ),
            ),
            // Expandable Detail Info
            if (_isExpanded)
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 4,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(Icons.person, color: Colors.blue),
                          title: Text("Nama Lengkap"),
                          subtitle: Text("Mohamad Fachri"),
                        ),
                        ListTile(
                          leading: Icon(Icons.numbers, color: Colors.blue),
                          title: Text("NIM"),
                          subtitle: Text("241011700554"),
                        ),
                        ListTile(
                          leading: Icon(Icons.school, color: Colors.blue),
                          title: Text("Kelas"),
                          subtitle: Text("04SIFP009"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String label, String count) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.blue, fontSize: 16)),
        Text(count, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }
}