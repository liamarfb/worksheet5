import 'package:flutter/material.dart';
import '../constants/student_identity.dart';

class Stage16DebuggingChallengesPage extends StatefulWidget {
  const Stage16DebuggingChallengesPage({super.key});

  @override
  State<Stage16DebuggingChallengesPage> createState() =>
      _Stage16DebuggingChallengesPageState();
}

class _Stage16DebuggingChallengesPageState
    extends State<Stage16DebuggingChallengesPage> {
  // Variabel penahan untuk Kasus D (dipertahankan dari versi awal repo worksheet5)
  bool _isNavigating = false;

  // Penyelesaian Kasus D: Mencegah navigasi ganda
  Future<void> _pindahHalamanAman() async {
    if (_isNavigating) return;

    setState(() => _isNavigating = true);

    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const DummyScreen()),
    );

    if (mounted) setState(() => _isNavigating = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 16: Debugging')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '$studentId - $studentName',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 16),

            // Penyelesaian Kasus A: Dibungkus Expanded
            const Row(
              children: [
                Icon(Icons.info, color: Colors.blue, size: 30),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Kasus A: $studentId - $studentName - teks ini sangat panjang sekali dan tadinya bikin error, tapi sekarang aman dan bisa turun baris.',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Penyelesaian Kasus B: ListView diberi batas tinggi agar tidak unbounded di dalam Column
            const Text(
              'Kasus B & C: Daftar Item',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: 220,
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) => ListTile(
                  dense: true,
                  tileColor: index % 2 == 0 ? Colors.grey[200] : Colors.white,
                  title: Text('Data Item ke-$index'),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Tombol untuk Kasus D
            ElevatedButton(
              onPressed: _isNavigating ? null : _pindahHalamanAman,
              child: const Text('Kasus D: Klik Pindah Halaman'),
            ),
            const SizedBox(height: 12),

            // Penyelesaian Kasus C: TextField di bawah (aman karena dibungkus SingleChildScrollView)
            const TextField(
              decoration: InputDecoration(
                labelText: 'Kasus C: Ketik di sini',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman tujuan untuk Kasus D
class DummyScreen extends StatelessWidget {
  const DummyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Detail')),
      body: const Center(
        child: Text('Berhasil masuk tanpa numpuk halaman! ($studentId - $studentName)'),
      ),
    );
  }
}
