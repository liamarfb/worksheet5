import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/course.dart';

class CourseService {
  final String assetPath;

  const CourseService({
    this.assetPath = 'assets/data/student_data.json',
  });

  Future<List<Course>> loadCourses({bool simulateError = false}) async {
    await Future.delayed(const Duration(milliseconds: 250));
    if (simulateError) {
      throw Exception('Gagal memuat data dari CourseService (simulasi error aset/jaringan).');
    }
    final jsonString = await rootBundle.loadString(assetPath);
    final data = jsonDecode(jsonString) as Map<String, dynamic>;
    final list = data['courses'] as List<dynamic>;
    return list
        .map((e) => Course.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
