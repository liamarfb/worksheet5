import 'package:flutter/material.dart';
import '../data/courses_data.dart';
import '../pages/course_detail_page.dart';
import '../widgets/course_card.dart';
import '../widgets/student_header_banner.dart';

class Stage09ReturningDataPage extends StatefulWidget {
  const Stage09ReturningDataPage({super.key});

  @override
  State<Stage09ReturningDataPage> createState() => _Stage09ReturningDataPageState();
}

class _Stage09ReturningDataPageState extends State<Stage09ReturningDataPage> {
  final List<Map<String, dynamic>> _courses = loadCourses();
  final Set<String> _favorites = {'MOB04'};

  Future<void> _openDetail(Map<String, dynamic> course) async {
    final code = course['code'] as String;
    final currentFav = _favorites.contains(code);

    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => CourseDetailPage(course: course, isFavorite: currentFav),
      ),
    );

    if (!mounted || result == null) return;
    setState(() {
      if (result) {
        _favorites.add(code);
      } else {
        _favorites.remove(code);
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result
              ? '${course['title']} ditandai Favorite (pop result: true)'
              : '${course['title']} dihapus dari Favorite (pop result: false)',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 9: Returning Data (pop result)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          StudentHeaderBanner(badgeText: '${_favorites.length} Favorite'),
          const SizedBox(height: 12),
          ..._courses.map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: CourseCard(
                course: c,
                isFavorite: _favorites.contains(c['code']),
                onTap: () => _openDetail(c),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
