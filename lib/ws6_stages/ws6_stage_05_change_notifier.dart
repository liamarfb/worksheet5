import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/student_identity.dart';
import '../providers/course_provider.dart';
import '../widgets/student_header_banner.dart';

class Ws6Stage05ChangeNotifierPage extends StatelessWidget {
  const Ws6Stage05ChangeNotifierPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 5: ChangeNotifier'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          StudentHeaderBanner(badgeText: '${provider.favorites.length} Favorites'),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('ChangeNotifier + notifyListeners()', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('Kode Favorites aktif: ${provider.favorites.join(', ')}'),
                  const Text('Identitas: $studentId • $studentName', style: TextStyle(fontSize: 12, color: Colors.blueGrey)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: ['MOB01', 'MOB02', 'MOB06'].map((code) {
                      final active = provider.isFavorite(code);
                      return FilterChip(
                        label: Text(code),
                        selected: active,
                        onSelected: (_) => context.read<CourseProvider>().toggleFavorite(code),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
