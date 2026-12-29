import 'dart:convert';

const String coursesJsonString = '''
[
  {
    "code": "MOB04",
    "title": "Responsive Layout",
    "credits": 3,
    "status": "Active",
    "category": "UI & Layout",
    "lecturer": "Dr. Ir. I Ketut Resika Arthana, S.T., M.Kom",
    "description": "Membangun antarmuka Flutter adaptif menggunakan constraints, MediaQuery, LayoutBuilder, breakpoint, Expanded, Wrap, dan GridView."
  },
  {
    "code": "MOB05",
    "title": "Navigation & Routing",
    "credits": 3,
    "status": "Active",
    "category": "Architecture",
    "lecturer": "Dr. Ir. I Ketut Resika Arthana, S.T., M.Kom",
    "description": "Mengelola perpindahan multi-screen menggunakan Navigator stack, passing data via constructor, returning data, NavigationBar, dan NavigationRail."
  },
  {
    "code": "MOB06",
    "title": "User Interaction & Forms",
    "credits": 3,
    "status": "Planned",
    "category": "Interaction",
    "lecturer": "Dr. Ir. I Ketut Resika Arthana, S.T., M.Kom",
    "description": "Menangani event pengguna dengan InkWell, GestureDetector, validasi Form/TextFormField, SnackBar, AlertDialog, dan indikator loading."
  },
  {
    "code": "MOB07",
    "title": "State Management",
    "credits": 3,
    "status": "Planned",
    "category": "Architecture",
    "lecturer": "Dr. Ir. I Ketut Resika Arthana, S.T., M.Kom",
    "description": "Mengelola state lokal dan global secara terstruktur menggunakan ValueNotifier, Provider, dan pola pemisahan UI dengan business logic."
  },
  {
    "code": "MOB08",
    "title": "REST API & Async Data",
    "credits": 3,
    "status": "Planned",
    "category": "Backend",
    "lecturer": "Dr. Ir. I Ketut Resika Arthana, S.T., M.Kom",
    "description": "Integrasi layanan HTTP/JSON secara asynchronous dengan Future, Stream, error handling, dan tampilan loading/empty state."
  },
  {
    "code": "MOB09",
    "title": "Local Storage & Testing",
    "credits": 2,
    "status": "Planned",
    "category": "Quality",
    "lecturer": "Dr. Ir. I Ketut Resika Arthana, S.T., M.Kom",
    "description": "Penyimpanan lokal perangkat, SharedPreferences, SQLite, serta penulisan unit test dan widget test pada Flutter."
  }
]
''';

List<Map<String, dynamic>> loadCourses() {
  final decoded = jsonDecode(coursesJsonString) as List<dynamic>;
  return decoded.map((e) => Map<String, dynamic>.from(e as Map)).toList();
}

const List<String> studentSkills = [
  'Flutter',
  'Dart',
  'Responsive UI',
  'Navigation',
  'Form Validation',
  'Git & GitHub',
  'REST API',
  'UI/UX Design',
];
