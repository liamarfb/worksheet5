import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/student_identity.dart';
import '../providers/course_provider.dart';
import '../widgets/student_header_banner.dart';

class Ws6Stage15DebuggingStatePage extends StatefulWidget {
  const Ws6Stage15DebuggingStatePage({super.key});

  @override
  State<Ws6Stage15DebuggingStatePage> createState() => _Ws6Stage15DebuggingStatePageState();
}

class _Ws6Stage15DebuggingStatePageState extends State<Ws6Stage15DebuggingStatePage> {
  String _asyncNote = 'Belum dijalankan';

  Future<void> _testMountedGuard() async {
    setState(() => _asyncNote = 'Menunggu proses async...');
    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return; // Kasus D: cek mounted sebelum setState setelah async
    setState(() => _asyncNote = 'Aman: mounted == true sebelum setState ($studentId)');
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 15: Debugging State'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          StudentHeaderBanner(badgeText: 'Kasus A-D'),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.notifications_active, color: Colors.teal),
              title: const Text('Kasus A: notifyListeners()'),
              subtitle: Text('Favorites aktif: ${provider.favorites.length}. Tanpa notifyListeners(), UI tidak rebuild.'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: const Icon(Icons.account_tree, color: Colors.indigo),
              title: Text('Kasus B: ProviderNotFoundException'),
              subtitle: Text('Context harus berada DI BAWAH ChangeNotifierProvider agar provider ditemukan.'),
            ),
          ),
          Card(
            color: provider.error != null ? Colors.red.shade50 : null,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Kasus C: Simulasi Error CourseService', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(provider.error ?? 'Status saat ini: Normal (${provider.courses.length} courses)'),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      OutlinedButton(
                        onPressed: () => context.read<CourseProvider>().loadCourses(simulateError: true),
                        child: const Text('Picu Error'),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: () => context.read<CourseProvider>().loadCourses(),
                        child: const Text('Pulihkan Data'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.verified_user, color: Colors.green),
              title: const Text('Kasus D: Guard if (!mounted) return;'),
              subtitle: Text(_asyncNote),
              trailing: TextButton(onPressed: _testMountedGuard, child: const Text('Uji')),
            ),
          ),
          const SizedBox(height: 6),
          const Text('$studentId • $studentName', style: TextStyle(fontSize: 12, color: Colors.blueGrey)),
        ],
      ),
    );
  }
}
