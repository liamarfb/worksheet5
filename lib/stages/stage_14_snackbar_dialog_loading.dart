import 'package:flutter/material.dart';
import '../constants/student_identity.dart';
import '../widgets/student_header_banner.dart';

class Stage14SnackbarDialogLoadingPage extends StatefulWidget {
  const Stage14SnackbarDialogLoadingPage({super.key});

  @override
  State<Stage14SnackbarDialogLoadingPage> createState() =>
      _Stage14SnackbarDialogLoadingPageState();
}

class _Stage14SnackbarDialogLoadingPageState
    extends State<Stage14SnackbarDialogLoadingPage> {
  bool _isLoading = false;
  String _status = 'Siap mengirim feedback praktikum.';

  Future<void> _confirmAndSend() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Konfirmasi Kirim Feedback'),
        content: const Text(
          'Simpan feedback atas nama $studentName ($studentId)?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Lanjutkan'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    setState(() {
      _isLoading = true;
      _status = 'Mengirim data...';
    });
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _status = 'Data feedback berhasil disimpan untuk $studentId - $studentName.';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Feedback berhasil disimpan!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 14: SnackBar, Dialog & Loading')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const StudentHeaderBanner(badgeText: 'Feedback UI'),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_status),
                    const SizedBox(height: 14),
                    if (_isLoading)
                      const Row(
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          ),
                          SizedBox(width: 10),
                          Text('Memproses pengiriman...'),
                        ],
                      )
                    else
                      FilledButton.icon(
                        onPressed: _confirmAndSend,
                        icon: const Icon(Icons.send),
                        label: const Text('Kirim dengan Konfirmasi Dialog'),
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
