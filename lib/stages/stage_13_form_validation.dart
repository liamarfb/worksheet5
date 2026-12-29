import 'package:flutter/material.dart';
import '../constants/student_identity.dart';
import '../widgets/student_header_banner.dart';

class Stage13FormValidationPage extends StatefulWidget {
  const Stage13FormValidationPage({super.key});

  @override
  State<Stage13FormValidationPage> createState() => _Stage13FormValidationPageState();
}

class _Stage13FormValidationPageState extends State<Stage13FormValidationPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController(text: studentName);
  final _nimCtrl = TextEditingController(text: studentId);
  final _commentCtrl = TextEditingController(text: 'Materi responsive dan navigasi sangat membantu.');
  String? _submittedSummary;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _nimCtrl.dispose();
    _commentCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _submittedSummary =
            'Feedback valid dari ${_nameCtrl.text} (${_nimCtrl.text}): "${_commentCtrl.text.trim()}"';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 13: Form Input & Validasi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const StudentHeaderBanner(badgeText: 'Form Validation'),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Nama', border: OutlineInputBorder()),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nimCtrl,
                decoration: const InputDecoration(labelText: 'NIM', border: OutlineInputBorder()),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'NIM wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _commentCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Komentar Feedback (min. 5 karakter)',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().length < 5) {
                    return 'Komentar wajib minimal 5 karakter';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.check),
                label: const Text('Validasi & Kirim'),
              ),
              if (_submittedSummary != null) ...[
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    border: Border.all(color: Colors.green),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(_submittedSummary!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
