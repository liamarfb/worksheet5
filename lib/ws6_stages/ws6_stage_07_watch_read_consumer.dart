import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/student_identity.dart';
import '../providers/course_provider.dart';
import '../widgets/student_header_banner.dart';

class Ws6Stage07WatchReadConsumerPage extends StatelessWidget {
  const Ws6Stage07WatchReadConsumerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final totalFavorites = context.watch<CourseProvider>().favorites.length;
    final courses = context.watch<CourseProvider>().courses;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 7: watch, read & Consumer'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          StudentHeaderBanner(badgeText: 'watch: $totalFavorites Fav'),
          const SizedBox(height: 12),
          // Consumer membatasi rebuild hanya pada kartu kecil ini
          Consumer<CourseProvider>(
            builder: (context, provider, child) {
              return Card(
                color: Colors.blue.shade50,
                child: ListTile(
                  leading: const Icon(Icons.bolt, color: Color(0xFF1565C0)),
                  title: Text('Consumer Counter: ${provider.favorites.length} Favorites'),
                  subtitle: const Text('Hanya area Consumer yang di-rebuild saat state berubah ($studentId)'),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          ...courses.take(3).map(
            (course) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(course.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('${course.code} • ${course.status} (onPressed memakai context.read)'),
                trailing: IconButton(
                  icon: Icon(
                    context.watch<CourseProvider>().isFavorite(course.code)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Colors.redAccent,
                  ),
                  onPressed: () => context.read<CourseProvider>().toggleFavorite(course.code),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
