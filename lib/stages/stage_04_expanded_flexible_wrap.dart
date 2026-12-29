import 'package:flutter/material.dart';
import '../data/courses_data.dart';
import '../widgets/student_header_banner.dart';

class Stage04ExpandedFlexibleWrapPage extends StatelessWidget {
  const Stage04ExpandedFlexibleWrapPage({super.key});

  Widget _buildBox(String title, Color color) {
    return Container(
      height: 76,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 4: Expanded, Flexible & Wrap')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const StudentHeaderBanner(badgeText: 'Flex 2:1 + Wrap'),
            const SizedBox(height: 16),
            const Text('Row dengan Expanded (flex 2 : 1):', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(flex: 2, child: _buildBox('Panel A (flex: 2)', const Color(0xFF1565C0))),
                const SizedBox(width: 8),
                Expanded(child: _buildBox('Panel B (flex: 1)', const Color(0xFF0F766E))),
              ],
            ),
            const SizedBox(height: 18),
            const Text('Row dengan Flexible (fit: loose):', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Flexible mengambil ruang sesuai ukuran isi teksnya'),
                  ),
                ),
                const SizedBox(width: 8),
                const Chip(label: Text('Status: OK')),
              ],
            ),
            const SizedBox(height: 18),
            const Text('Wrap dengan 8 Skill Chip (otomatis pindah baris):', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: studentSkills
                  .map((s) => Chip(
                        avatar: const Icon(Icons.check_circle_outline, size: 16),
                        label: Text(s),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
