import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/student_identity.dart';
import '../models/course.dart';
import '../providers/course_provider.dart';
import '../widgets/student_header_banner.dart';

class CourseDetailPage extends StatelessWidget {
  final Course course;

  const CourseDetailPage({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    final isFav = context.watch<CourseProvider>().isFavorite(course.code);

    return Scaffold(
      appBar: AppBar(
        title: Text(course.title),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StudentHeaderBanner(badgeText: course.code),
            const SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: Colors.blueGrey.shade200),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.title,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F294A)),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        Chip(label: Text('Kode: ${course.code}')),
                        Chip(label: Text('${course.credits} SKS')),
                        Chip(label: Text('Status: ${course.status}')),
                        Chip(label: Text(course.category)),
                      ],
                    ),
                    const Divider(height: 24),
                    Text('Dosen: ${course.lecturer}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Text(course.description, style: const TextStyle(height: 1.45)),
                    const SizedBox(height: 12),
                    const Text(
                      'Shared State Sync • $studentId - $studentName',
                      style: TextStyle(fontSize: 12, color: Colors.blueGrey),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  context.read<CourseProvider>().toggleFavorite(course.code);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isFav
                            ? '${course.title} dihapus dari Favorites'
                            : '${course.title} ditambahkan ke Favorites',
                      ),
                    ),
                  );
                },
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
                label: Text(isFav ? 'Tersimpan di Favorites (Ketuk untuk Hapus)' : 'Tambahkan ke Favorites'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
