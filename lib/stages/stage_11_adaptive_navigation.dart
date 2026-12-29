import 'package:flutter/material.dart';
import '../constants/student_identity.dart';
import '../data/courses_data.dart';
import '../widgets/course_card.dart';
import '../widgets/student_header_banner.dart';

class Stage11AdaptiveNavigationPage extends StatefulWidget {
  const Stage11AdaptiveNavigationPage({super.key});

  @override
  State<Stage11AdaptiveNavigationPage> createState() => _Stage11AdaptiveNavigationPageState();
}

class _Stage11AdaptiveNavigationPageState extends State<Stage11AdaptiveNavigationPage> {
  int _selectedIndex = 1;
  final _courses = loadCourses();

  @override
  Widget build(BuildContext context) {
    final pages = [
      const Padding(
        padding: EdgeInsets.all(16),
        child: StudentHeaderBanner(badgeText: 'Home'),
      ),
      ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _courses.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (_, i) => CourseCard(course: _courses[i]),
      ),
      const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            StudentHeaderBanner(badgeText: 'Profile'),
            SizedBox(height: 12),
            ListTile(title: Text(studentName), subtitle: Text('$studentId • $studentClass')),
          ],
        ),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isExpanded = constraints.maxWidth >= 840;
        if (!isExpanded) {
          return Scaffold(
            appBar: AppBar(title: const Text('Tahap 11: Adaptive (NavigationBar)')),
            body: pages[_selectedIndex],
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (i) => setState(() => _selectedIndex = i),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.school), label: 'Courses'),
                NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
              ],
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(title: const Text('Tahap 11: Adaptive (NavigationRail)')),
          body: Row(
            children: [
              NavigationRail(
                selectedIndex: _selectedIndex,
                labelType: NavigationRailLabelType.all,
                onDestinationSelected: (i) => setState(() => _selectedIndex = i),
                destinations: const [
                  NavigationRailDestination(icon: Icon(Icons.home), label: Text('Home')),
                  NavigationRailDestination(icon: Icon(Icons.school), label: Text('Courses')),
                  NavigationRailDestination(icon: Icon(Icons.person), label: Text('Profile')),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
                      child: StudentHeaderBanner(badgeText: 'Expanded • NavigationRail'),
                    ),
                    Expanded(child: pages[_selectedIndex]),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
