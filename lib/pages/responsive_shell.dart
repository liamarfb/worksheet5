import 'package:flutter/material.dart';
import '../data/courses_data.dart';
import 'course_detail_page.dart';
import 'courses_page.dart';
import 'home_page.dart';
import 'profile_page.dart';

class ResponsiveShell extends StatefulWidget {
  final int initialIndex;
  const ResponsiveShell({super.key, this.initialIndex = 1});

  @override
  State<ResponsiveShell> createState() => _ResponsiveShellState();
}

class _ResponsiveShellState extends State<ResponsiveShell> {
  late int _selectedIndex;
  final List<Map<String, dynamic>> _courses = loadCourses();
  final Set<String> _favoriteCodes = {'MOB04'};
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  void _toggleFavorite(Map<String, dynamic> course) {
    final code = course['code'] as String;
    setState(() {
      if (_favoriteCodes.contains(code)) {
        _favoriteCodes.remove(code);
      } else {
        _favoriteCodes.add(code);
      }
    });
  }

  Future<void> _openCourseDetail(Map<String, dynamic> course) async {
    if (_isNavigating) return; // Guard mencegah navigasi ganda
    _isNavigating = true;
    try {
      final code = course['code'] as String;
      final result = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => CourseDetailPage(
            course: course,
            isFavorite: _favoriteCodes.contains(code),
          ),
        ),
      );
      if (!mounted || result == null) return;
      setState(() {
        if (result) {
          _favoriteCodes.add(code);
        } else {
          _favoriteCodes.remove(code);
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result
                ? '${course['title']} ditambahkan ke Favorite'
                : '${course['title']} dihapus dari Favorite',
          ),
        ),
      );
    } finally {
      _isNavigating = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        courses: _courses,
        favoriteCodes: _favoriteCodes,
        onOpenCourse: _openCourseDetail,
        onToggleFavorite: _toggleFavorite,
        onGoToCourses: () => setState(() => _selectedIndex = 1),
      ),
      CoursesPage(
        courses: _courses,
        favoriteCodes: _favoriteCodes,
        onOpenCourse: _openCourseDetail,
        onToggleFavorite: _toggleFavorite,
      ),
      ProfilePage(favoriteCount: _favoriteCodes.length),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isExpanded = constraints.maxWidth >= 840;
        if (!isExpanded) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Course Explorer'),
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
            ),
            body: pages[_selectedIndex],
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (i) => setState(() => _selectedIndex = i),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.school_outlined), selectedIcon: Icon(Icons.school), label: 'Courses'),
                NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
              ],
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Course Explorer'),
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Colors.white,
          ),
          body: Row(
            children: [
              NavigationRail(
                selectedIndex: _selectedIndex,
                labelType: NavigationRailLabelType.all,
                onDestinationSelected: (i) => setState(() => _selectedIndex = i),
                destinations: const [
                  NavigationRailDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: Text('Home')),
                  NavigationRailDestination(icon: Icon(Icons.school_outlined), selectedIcon: Icon(Icons.school), label: Text('Courses')),
                  NavigationRailDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: Text('Profile')),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: pages[_selectedIndex]),
            ],
          ),
        );
      },
    );
  }
}
