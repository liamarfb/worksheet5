import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/course.dart';
import '../providers/course_provider.dart';
import '../widgets/course_card.dart';
import '../widgets/student_header_banner.dart';
import 'course_detail_page.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  void _openDetail(BuildContext context, Course course) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CourseDetailPage(course: course)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();
    final favs = provider.favoriteCourses;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          StudentHeaderBanner(badgeText: '${favs.length} Favorites'),
          const SizedBox(height: 14),
          Expanded(
            child: favs.isEmpty
                ? const Center(
                    child: Text('Belum ada course favorite. Ketuk ikon hati pada daftar course.'),
                  )
                : ListView.separated(
                    itemCount: favs.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (_, i) => CourseCard(
                      course: favs[i],
                      onTap: () => _openDetail(context, favs[i]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
