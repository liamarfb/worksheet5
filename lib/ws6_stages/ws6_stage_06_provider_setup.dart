import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/student_identity.dart';
import '../providers/course_provider.dart';
import '../widgets/student_header_banner.dart';

class Ws6Stage06ProviderSetupPage extends StatelessWidget {
  const Ws6Stage06ProviderSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 6: Provider Setup'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const StudentHeaderBanner(badgeText: 'Provider Active'),
            const SizedBox(height: 14),
            Card(
              child: ListTile(
                leading: const Icon(Icons.hub, color: Color(0xFF1565C0)),
                title: const Text('ChangeNotifierProvider Terpasang di Root App'),
                subtitle: Text(
                  'Courses tersedia: ${provider.courses.length} • Favorites: ${provider.favorites.length}\n'
                  '$studentId - $studentName',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
