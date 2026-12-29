import 'package:flutter/material.dart';
import '../constants/student_identity.dart';
import '../data/courses_data.dart';
import '../widgets/course_card.dart';
import '../widgets/student_header_banner.dart';

class Stage10NavigationBarPage extends StatefulWidget {
  const Stage10NavigationBarPage({super.key});

  @override
  State<Stage10NavigationBarPage> createState() => _Stage10NavigationBarPageState();
}

class _Stage10NavigationBarPageState extends State<Stage10NavigationBarPage> {
  int _selectedIndex = 0;
  final _courses = loadCourses();

  @override
  Widget build(BuildContext context) {
    final pages = [
      ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          StudentHeaderBanner(badgeText: 'Home'),
          SizedBox(height: 14),
          Card(
            child: ListTile(
              leading: Icon(Icons.home),
              title: Text('Beranda Course Explorer'),
              subtitle: Text('Gunakan NavigationBar di bawah untuk berpindah tab utama.'),
            ),
          ),
        ],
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
            SizedBox(height: 14),
            Card(
              child: ListTile(
                leading: Icon(Icons.badge),
                title: Text(studentName),
                subtitle: Text('NIM: $studentId • Kelas: $studentClass'),
              ),
            ),
          ],
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 10: NavigationBar')),
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.school_outlined), selectedIcon: Icon(Icons.school), label: 'Courses'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
