import 'package:flutter/material.dart';
import '../constants/student_identity.dart';
import '../widgets/student_header_banner.dart';

class CourseDetailPage extends StatelessWidget {
  final Map<String, dynamic> course;
  final bool isFavorite;

  const CourseDetailPage({
    super.key,
    required this.course,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(course['title'] as String),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StudentHeaderBanner(badgeText: course['code'] as String),
            const SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course['title'] as String,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        Chip(label: Text('Kode: ${course['code']}')),
                        Chip(label: Text('${course['credits']} SKS')),
                        Chip(label: Text('Status: ${course['status']}')),
                        Chip(label: Text('${course['category']}')),
                      ],
                    ),
                    const Divider(height: 24),
                    Text(
                      'Dosen: ${course['lecturer']}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      course['description'] as String,
                      style: const TextStyle(height: 1.45),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Diakses oleh: $studentId - $studentName ($studentClass)',
                      style: TextStyle(color: Colors.blueGrey.shade600, fontSize: 12.5),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => Navigator.pop(context, !isFavorite),
                    icon: Icon(isFavorite ? Icons.favorite_border : Icons.favorite),
                    label: Text(isFavorite ? 'Hapus Favorite' : 'Pilih / Favorite'),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
