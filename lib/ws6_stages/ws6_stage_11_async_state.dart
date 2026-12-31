import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/course_provider.dart';
import '../widgets/course_card.dart';
import '../widgets/student_header_banner.dart';

class Ws6Stage11AsyncStatePage extends StatelessWidget {
  const Ws6Stage11AsyncStatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();
    final stateLabel = provider.isLoading
        ? 'Loading'
        : provider.error != null
            ? 'Error'
            : 'Success (${provider.courses.length})';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 11: Provider Async State'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            StudentHeaderBanner(badgeText: stateLabel),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => context.read<CourseProvider>().loadCourses(),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Load Normal'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => context.read<CourseProvider>().loadCourses(simulateError: true),
                    icon: const Icon(Icons.error_outline),
                    label: const Text('Simulasi Error'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: provider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : provider.error != null
                      ? Center(
                          child: Card(
                            color: Colors.red.shade50,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.error, color: Colors.red, size: 36),
                                  const SizedBox(height: 8),
                                  Text(provider.error!, textAlign: TextAlign.center),
                                  const SizedBox(height: 10),
                                  FilledButton(
                                    onPressed: () => context.read<CourseProvider>().loadCourses(),
                                    child: const Text('Coba Lagi'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      : ListView.separated(
                          itemCount: provider.courses.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 10),
                          itemBuilder: (_, i) => CourseCard(course: provider.courses[i]),
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
