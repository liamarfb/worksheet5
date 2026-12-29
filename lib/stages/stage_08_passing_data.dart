import 'package:flutter/material.dart';
import '../data/courses_data.dart';
import '../pages/course_detail_page.dart';
import '../widgets/course_card.dart';
import '../widgets/student_header_banner.dart';

class Stage08PassingDataPage extends StatelessWidget {
  const Stage08PassingDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = loadCourses();
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 8: Passing Data ke Detail')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const StudentHeaderBanner(badgeText: 'List -> Detail'),
          const SizedBox(height: 12),
          ...courses.map(
            (course) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: CourseCard(
                course: course,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CourseDetailPage(course: course),
                    ),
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
