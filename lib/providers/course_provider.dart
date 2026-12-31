import 'package:flutter/foundation.dart';
import '../models/course.dart';
import '../repositories/course_repository.dart';

class CourseProvider extends ChangeNotifier {
  final CourseRepository repository;

  CourseProvider(this.repository);

  List<Course> courses = [];
  final Set<String> favorites = {'MOB01', 'MOB02'};
  bool isLoading = false;
  String? error;

  List<Course> get favoriteCourses =>
      courses.where((c) => favorites.contains(c.code)).toList();

  bool isFavorite(String code) => favorites.contains(code);

  void toggleFavorite(String code) {
    if (favorites.contains(code)) {
      favorites.remove(code);
    } else {
      favorites.add(code);
    }
    notifyListeners();
  }

  Future<void> loadCourses({bool simulateError = false}) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      courses = await repository.getCourses(simulateError: simulateError);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
