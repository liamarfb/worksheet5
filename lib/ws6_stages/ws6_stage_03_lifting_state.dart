import 'package:flutter/material.dart';
import '../constants/student_identity.dart';
import '../widgets/student_header_banner.dart';

class Ws6Stage03LiftingStatePage extends StatefulWidget {
  const Ws6Stage03LiftingStatePage({super.key});

  @override
  State<Ws6Stage03LiftingStatePage> createState() => _Ws6Stage03LiftingStatePageState();
}

class _Ws6Stage03LiftingStatePageState extends State<Ws6Stage03LiftingStatePage> {
  bool _isFavorite = true; // Single Source of Truth di ancestor terdekat

  void _handleFavoriteChanged() {
    setState(() => _isFavorite = !_isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 3: Lifting State Up'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const StudentHeaderBanner(badgeText: 'Single Source of Truth'),
            const SizedBox(height: 14),
            _StatusBadgeWidget(isFavorite: _isFavorite),
            const SizedBox(height: 12),
            _ToggleCourseCard(
              isFavorite: _isFavorite,
              onFavoriteChanged: _handleFavoriteChanged,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadgeWidget extends StatelessWidget {
  final bool isFavorite;
  const _StatusBadgeWidget({required this.isFavorite});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isFavorite ? Colors.teal.shade50 : Colors.grey.shade100,
      child: ListTile(
        leading: Icon(isFavorite ? Icons.check_circle : Icons.circle_outlined, color: Colors.teal),
        title: Text('Sinkronisasi Child #1: ${isFavorite ? "Favorite Aktif" : "Belum Favorite"}'),
        subtitle: const Text('Membaca state langsung dari Parent ($studentId - $studentName)'),
      ),
    );
  }
}

class _ToggleCourseCard extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onFavoriteChanged;

  const _ToggleCourseCard({
    required this.isFavorite,
    required this.onFavoriteChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: const Text('State Management (MOB06)', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('Child #2 mengirim aksi lewat callback onFavoriteChanged'),
        trailing: FilledButton.icon(
          onPressed: onFavoriteChanged,
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          label: Text(isFavorite ? 'Favorited' : 'Favorite'),
        ),
      ),
    );
  }
}
