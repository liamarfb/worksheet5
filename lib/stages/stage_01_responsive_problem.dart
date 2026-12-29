import 'package:flutter/material.dart';
import '../constants/student_identity.dart';

class Stage01ResponsiveProblemPage extends StatelessWidget {
  const Stage01ResponsiveProblemPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 1: Hard-Coded vs Flexible')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Lebar layar saat ini: ${screenWidth.toStringAsFixed(0)} px',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              '1. Masalah Hard-Coded (width: 500 di layar sempit):',
              style: TextStyle(fontWeight: FontWeight.w600, color: Colors.red),
            ),
            const SizedBox(height: 6),
            // Dibungkus SingleChildScrollView horizontal agar simulasi terlihat jelas
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Container(
                width: 500,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  border: Border.all(color: Colors.red, width: 1.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  '$studentId - $studentName (width tetap 500 px melebihi layar 390 px)',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '2. Solusi Responsif (width: double.infinity & Expanded):',
              style: TextStyle(fontWeight: FontWeight.w600, color: Colors.green),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                border: Border.all(color: Colors.green, width: 1.5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$studentId - $studentName',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Container dengan double.infinity otomatis mengikuti lebar parent tanpa overflow pada layar phone maupun tablet.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.blue.shade300),
                    ),
                    child: const Text('Panel Kiri (Expanded)'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.indigo.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.indigo.shade300),
                    ),
                    child: const Text('Panel Kanan (Expanded)'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
