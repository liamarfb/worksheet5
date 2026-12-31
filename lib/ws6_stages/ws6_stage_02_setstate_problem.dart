import 'package:flutter/material.dart';
import '../constants/student_identity.dart';
import '../widgets/student_header_banner.dart';

class Ws6Stage02SetStateProblemPage extends StatefulWidget {
  const Ws6Stage02SetStateProblemPage({super.key});

  @override
  State<Ws6Stage02SetStateProblemPage> createState() => _Ws6Stage02SetStateProblemPageState();
}

class _Ws6Stage02SetStateProblemPageState extends State<Ws6Stage02SetStateProblemPage> {
  final Set<String> _favorites = {'MOB01', 'MOB06'};

  void _toggle(String code) {
    setState(() {
      if (_favorites.contains(code)) {
        _favorites.remove(code);
      } else {
        _favorites.add(code);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 2: Prop Drilling setState'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const StudentHeaderBanner(badgeText: 'Prop Drilling'),
          const SizedBox(height: 12),
          _SummaryChild(favoriteCount: _favorites.length),
          const SizedBox(height: 12),
          _MiddleWrapperChild(
            favorites: _favorites,
            onToggleFavorite: _toggle,
          ),
        ],
      ),
    );
  }
}

class _SummaryChild extends StatelessWidget {
  final int favoriteCount;
  const _SummaryChild({required this.favoriteCount});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue.shade50,
      child: ListTile(
        leading: const Icon(Icons.favorite, color: Colors.redAccent),
        title: Text('CourseSummary: $favoriteCount Favorites'),
        subtitle: const Text('Data dikirim dari Parent -> Child lewat constructor ($studentId - $studentName)'),
      ),
    );
  }
}

class _MiddleWrapperChild extends StatelessWidget {
  final Set<String> favorites;
  final ValueChanged<String> onToggleFavorite;

  const _MiddleWrapperChild({
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    // Widget perantara tidak memakai favorites, hanya meneruskan ke child di bawahnya (prop drilling)
    return _CourseListLeaf(
      favorites: favorites,
      onToggleFavorite: onToggleFavorite,
    );
  }
}

class _CourseListLeaf extends StatelessWidget {
  final Set<String> favorites;
  final ValueChanged<String> onToggleFavorite;

  const _CourseListLeaf({
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    const items = [
      ('MOB01', 'Git & GitHub'),
      ('MOB02', 'Dart Fundamentals'),
      ('MOB06', 'State Management'),
    ];
    return Column(
      children: items.map((item) {
        final isFav = favorites.contains(item.$1);
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            title: Text(item.$2, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text('${item.$1} • Callback naik ke Parent'),
            trailing: IconButton(
              icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? Colors.red : null),
              onPressed: () => onToggleFavorite(item.$1),
            ),
          ),
        );
      }).toList(),
    );
  }
}
