import 'package:flutter/material.dart';
import '../data/courses_data.dart';
import '../widgets/course_card.dart';
import '../widgets/student_header_banner.dart';

class Stage05GridViewResponsivePage extends StatelessWidget {
  const Stage05GridViewResponsivePage({super.key});

  int _columnsFor(double width) {
    if (width < 600) return 1;
    if (width < 840) return 2;
    return 3;
  }

  @override
  Widget build(BuildContext context) {
    final courses = loadCourses();
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 5: GridView Responsif')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final cols = _columnsFor(constraints.maxWidth);
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                StudentHeaderBanner(badgeText: '$cols Kolom'),
                const SizedBox(height: 12),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: cols,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: cols == 1 ? 2.4 : 1.55,
                    ),
                    itemCount: courses.length,
                    itemBuilder: (context, index) => CourseCard(course: courses[index]),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
