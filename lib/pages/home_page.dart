import 'package:flutter/material.dart';
import '../widgets/course_card.dart';
import '../widgets/student_header_banner.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> courses;
  final Set<String> favoriteCodes;
  final ValueChanged<Map<String, dynamic>> onOpenCourse;
  final ValueChanged<Map<String, dynamic>> onToggleFavorite;
  final VoidCallback onGoToCourses;

  const HomePage({
    super.key,
    required this.courses,
    required this.favoriteCodes,
    required this.onOpenCourse,
    required this.onToggleFavorite,
    required this.onGoToCourses,
  });

  @override
  Widget build(BuildContext context) {
    final activeCount = courses.where((c) => c['status'] == 'Active').length;
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 600;
        final statCards = [
          _StatCard(icon: Icons.menu_book, label: 'Total Course', value: '${courses.length}', color: const Color(0xFF1565C0)),
          _StatCard(icon: Icons.play_circle, label: 'Active', value: '$activeCount', color: const Color(0xFF0F766E)),
          _StatCard(icon: Icons.favorite, label: 'Favorite', value: '${favoriteCodes.length}', color: Colors.redAccent),
        ];

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            StudentHeaderBanner(badgeText: isWide ? 'Expanded' : 'Compact'),
            const SizedBox(height: 14),
            Row(
              children: [
                for (int i = 0; i < statCards.length; i++) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(child: statCards[i]),
                ],
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Featured Courses',
                    style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold),
                  ),
                ),
                TextButton(
                  onPressed: onGoToCourses,
                  child: const Text('Lihat Semua'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (isWide)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: constraints.maxWidth >= 900 ? 3 : 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.55,
                ),
                itemCount: courses.length,
                itemBuilder: (_, i) {
                  final c = courses[i];
                  return CourseCard(
                    course: c,
                    isFavorite: favoriteCodes.contains(c['code']),
                    onTap: () => onOpenCourse(c),
                    onToggleFavorite: () => onToggleFavorite(c),
                  );
                },
              )
            else
              ...courses.take(3).map(
                (c) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: CourseCard(
                    course: c,
                    isFavorite: favoriteCodes.contains(c['code']),
                    onTap: () => onOpenCourse(c),
                    onToggleFavorite: () => onToggleFavorite(c),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text(label, style: TextStyle(color: Colors.blueGrey.shade600, fontSize: 11.5)),
          ],
        ),
      ),
    );
  }
}
