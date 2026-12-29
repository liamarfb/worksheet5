import 'package:flutter/material.dart';
import '../constants/student_identity.dart';
import '../widgets/student_header_banner.dart';

class Stage02MediaQueryPage extends StatelessWidget {
  const Stage02MediaQueryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;
    final category = size.width < 600 ? 'Compact' : 'Wide';

    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 2: MediaQuery')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StudentHeaderBanner(badgeText: category),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Informasi Layar (MediaQuery)',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const Divider(),
                    Text('Nama        : $studentName'),
                    Text('NIM         : $studentId'),
                    Text('Width       : ${size.width.toStringAsFixed(0)} px'),
                    Text('Height      : ${size.height.toStringAsFixed(0)} px'),
                    Text('Orientation : ${orientation.name}'),
                    const SizedBox(height: 8),
                    Chip(
                      avatar: Icon(
                        category == 'Compact' ? Icons.phone_android : Icons.tablet_mac,
                        size: 18,
                      ),
                      label: Text('Kategori Layar: $category'),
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
