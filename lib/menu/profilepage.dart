import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 10),

            // Foto Profil
            const CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            const SizedBox(height: 16),

            // Nama & Kelas Singkat
            const Text(
              "Hubaib Akhtar AF",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "11 PPLG 2 / 18",
              style: TextStyle(color: Colors.grey[600]),
            ),

            const SizedBox(height: 24),

            // Card Identitas Lengkap & Bio
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.person_outline),
                      title: Text("Nama Lengkap"),
                      subtitle: Text("Hubaib Akhtar Al Fariezy"),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.school_outlined),
                      title: Text("Kelas / No. Absen"),
                      subtitle: Text("11 PPLG 2 | 18 "),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.info_outline),
                      title: Text("Bio Singkat"),
                      subtitle: Text(
                        "Sedang Membuat Contekan",
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}