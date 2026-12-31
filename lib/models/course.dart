class Course {
  final String code;
  final String title;
  final int credits;
  final String status;
  final String category;
  final String lecturer;
  final String description;

  const Course({
    required this.code,
    required this.title,
    required this.credits,
    required this.status,
    required this.category,
    required this.lecturer,
    required this.description,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      code: json['code'] as String,
      title: json['title'] as String,
      credits: json['credits'] as int,
      status: json['status'] as String,
      category: (json['category'] as String?) ?? 'General',
      lecturer: (json['lecturer'] as String?) ?? '-',
      description: (json['description'] as String?) ?? '',
    );
  }
}
