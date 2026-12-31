import 'package:flutter/material.dart';
import '../constants/student_identity.dart';
import '../widgets/student_header_banner.dart';

class Ws6Stage04ValueNotifierPage extends StatefulWidget {
  const Ws6Stage04ValueNotifierPage({super.key});

  @override
  State<Ws6Stage04ValueNotifierPage> createState() => _Ws6Stage04ValueNotifierPageState();
}

class _Ws6Stage04ValueNotifierPageState extends State<Ws6Stage04ValueNotifierPage> {
  final ValueNotifier<int> _favoriteCounter = ValueNotifier<int>(2);

  @override
  void dispose() {
    _favoriteCounter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 4: ValueNotifier'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const StudentHeaderBanner(badgeText: 'ValueNotifier'),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text('Jumlah Favorite (tanpa setState parent):'),
                    const SizedBox(height: 8),
                    ValueListenableBuilder<int>(
                      valueListenable: _favoriteCounter,
                      builder: (context, value, child) {
                        return Text(
                          '$value',
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () {
                            if (_favoriteCounter.value > 0) _favoriteCounter.value--;
                          },
                          icon: const Icon(Icons.remove),
                          label: const Text('Kurangi'),
                        ),
                        const SizedBox(width: 12),
                        FilledButton.icon(
                          onPressed: () => _favoriteCounter.value++,
                          icon: const Icon(Icons.add),
                          label: const Text('Tambah'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '$studentId • $studentName — Hanya ValueListenableBuilder yang di-rebuild.',
                      style: TextStyle(fontSize: 12, color: Colors.blueGrey),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
