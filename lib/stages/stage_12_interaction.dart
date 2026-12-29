import 'package:flutter/material.dart';
import '../data/courses_data.dart';
import '../widgets/course_card.dart';
import '../widgets/student_header_banner.dart';

class Stage12InteractionPage extends StatefulWidget {
  const Stage12InteractionPage({super.key});

  @override
  State<Stage12InteractionPage> createState() => _Stage12InteractionPageState();
}

class _Stage12InteractionPageState extends State<Stage12InteractionPage> {
  final _courses = loadCourses();
  final Set<String> _favorites = {'MOB04'};
  String _lastEvent = 'Tap kartu, tekan ikon favorite, atau tahan lama (long press).';

  void _toggleFavorite(Map<String, dynamic> course) {
    final code = course['code'] as String;
    setState(() {
      if (_favorites.contains(code)) {
        _favorites.remove(code);
        _lastEvent = 'Favorite dihapus: ${course['title']}';
      } else {
        _favorites.add(code);
        _lastEvent = 'Ditandai Favorite: ${course['title']}';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 12: Button, InkWell & Gesture')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          StudentHeaderBanner(badgeText: '${_favorites.length} Favorite'),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text('Event terakhir: $_lastEvent'),
          ),
          const SizedBox(height: 12),
          ..._courses.take(3).map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: CourseCard(
                course: c,
                isFavorite: _favorites.contains(c['code']),
                onTap: () => _toggleFavorite(c),
                onToggleFavorite: () => _toggleFavorite(c),
                onLongPress: () {
                  setState(() {
                    _lastEvent = 'Long Press pada ${c['code']} (${c['credits']} SKS - ${c['category']})';
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Info Long Press: ${c['title']} • ${c['lecturer']}')),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
