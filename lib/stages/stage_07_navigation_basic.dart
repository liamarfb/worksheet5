import 'package:flutter/material.dart';
import '../constants/student_identity.dart';
import '../widgets/student_header_banner.dart';

class Stage07NavigationBasicPage extends StatelessWidget {
  const Stage07NavigationBasicPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 7: HomePage (Navigator)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const StudentHeaderBanner(badgeText: 'Home'),
            const SizedBox(height: 20),
            const Text(
              'Demonstrasi Navigator.push() dan Navigator.pop()',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tekan tombol di bawah untuk mendorong DetailPage ke atas navigation stack.',
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Stage07DetailPage()),
                );
              },
              icon: const Icon(Icons.open_in_new),
              label: const Text('Buka Detail'),
            ),
          ],
        ),
      ),
    );
  }
}

class Stage07DetailPage extends StatelessWidget {
  const Stage07DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DetailPage')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const StudentHeaderBanner(badgeText: 'Detail'),
            const SizedBox(height: 16),
            const Text(
              'Halaman Detail berhasil dibuka via Navigator.push().\n'
              'AppBar otomatis menampilkan tombol Back, atau gunakan tombol pop di bawah.',
            ),
            const SizedBox(height: 12),
            Text('Identitas: $studentId - $studentName'),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali (Navigator.pop)'),
            ),
          ],
        ),
      ),
    );
  }
}
