import 'package:flutter/material.dart';
import '../constants/student_identity.dart';
import '../widgets/student_header_banner.dart';

class Stage06ScrollableKeyboardPage extends StatelessWidget {
  const Stage06ScrollableKeyboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 6: Scrollable Content & Keyboard')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const StudentHeaderBanner(badgeText: 'Scrollable'),
            const SizedBox(height: 14),
            ...List.generate(
              4,
              (i) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(child: Text('${i + 1}')),
                  title: Text('Ringkasan Modul Praktikum ${i + 1}'),
                  subtitle: const Text('Konten profil melebihi tinggi layar untuk uji SingleChildScrollView.'),
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Form Catatan (Aman Saat Keyboard Muncul):', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextFormField(
              initialValue: studentName,
              decoration: const InputDecoration(
                labelText: 'Nama Mahasiswa',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextFormField(
              initialValue: studentId,
              decoration: const InputDecoration(
                labelText: 'NIM',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            const TextField(
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Catatan Praktikum',
                hintText: 'Tulis catatan saat keyboard aktif...',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
