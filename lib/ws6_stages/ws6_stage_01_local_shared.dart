import 'package:flutter/material.dart';
import '../constants/student_identity.dart';
import '../widgets/student_header_banner.dart';

class Ws6Stage01LocalSharedPage extends StatefulWidget {
  const Ws6Stage01LocalSharedPage({super.key});

  @override
  State<Ws6Stage01LocalSharedPage> createState() => _Ws6Stage01LocalSharedPageState();
}

class _Ws6Stage01LocalSharedPageState extends State<Ws6Stage01LocalSharedPage> {
  bool _showClassificationDetail = true;
  bool _isLocalFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 1: Local vs Shared State'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const StudentHeaderBanner(badgeText: 'Local vs Shared'),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Contoh Local State (setState)',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          _isLocalFavorite ? Icons.favorite : Icons.favorite_border,
                          color: _isLocalFavorite ? Colors.redAccent : Colors.blueGrey,
                        ),
                        onPressed: () => setState(() => _isLocalFavorite = !_isLocalFavorite),
                      ),
                    ],
                  ),
                  Text('Favorite lokal sementara: ${_isLocalFavorite ? "Aktif" : "Nonaktif"}'),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () => setState(() => _showClassificationDetail = !_showClassificationDetail),
                    icon: Icon(_showClassificationDetail ? Icons.visibility_off : Icons.visibility),
                    label: Text(_showClassificationDetail ? 'Sembunyikan Klasifikasi' : 'Tampilkan Klasifikasi'),
                  ),
                ],
              ),
            ),
          ),
          if (_showClassificationDetail) ...[
            const SizedBox(height: 12),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Klasifikasi 5 State Course Explorer:', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('1. Show/Hide deskripsi card -> Local State (hanya 1 widget)'),
                    Text('2. Query teks search sementara -> Local State (1 screen)'),
                    Text('3. Daftar Courses (JSON/API) -> Shared State (Home & Courses)'),
                    Text('4. Set Favorites -> Shared State (Home, Courses, Detail, Favorites)'),
                    Text('5. Status Loading/Error async -> Shared State (CourseProvider)'),
                    SizedBox(height: 6),
                    Text('Identitas: $studentId • $studentName', style: TextStyle(fontSize: 12, color: Colors.blueGrey)),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
