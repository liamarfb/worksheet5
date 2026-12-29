import 'package:flutter/material.dart';
import '../widgets/course_card.dart';
import '../widgets/student_header_banner.dart';

class CoursesPage extends StatefulWidget {
  final List<Map<String, dynamic>> courses;
  final Set<String> favoriteCodes;
  final ValueChanged<Map<String, dynamic>> onOpenCourse;
  final ValueChanged<Map<String, dynamic>> onToggleFavorite;

  const CoursesPage({
    super.key,
    required this.courses,
    required this.favoriteCodes,
    required this.onOpenCourse,
    required this.onToggleFavorite,
  });

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  String _query = '';

  int _columnsFor(double width) {
    if (width < 600) return 1;
    if (width < 840) return 2;
    return 3;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = widget.courses.where((c) {
      final q = _query.trim().toLowerCase();
      if (q.isEmpty) return true;
      return (c['title'] as String).toLowerCase().contains(q) ||
          (c['code'] as String).toLowerCase().contains(q);
    }).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = _columnsFor(constraints.maxWidth);
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              StudentHeaderBanner(badgeText: '$cols Kolom • ${filtered.length} Course'),
              const SizedBox(height: 12),
              TextField(
                onChanged: (val) => setState(() => _query = val),
                decoration: InputDecoration(
                  hintText: 'Search courses...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.blueGrey.shade50,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: cols == 1
                    ? ListView.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (_, i) => _buildItem(filtered[i]),
                      )
                    : GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.55,
                        ),
                        itemCount: filtered.length,
                        itemBuilder: (_, i) => _buildItem(filtered[i]),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildItem(Map<String, dynamic> course) {
    return CourseCard(
      course: course,
      isFavorite: widget.favoriteCodes.contains(course['code']),
      onTap: () => widget.onOpenCourse(course),
      onToggleFavorite: () => widget.onToggleFavorite(course),
      onLongPress: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${course['code']} - ${course['title']} (${course['credits']} SKS)'),
          ),
        );
      },
    );
  }
}
