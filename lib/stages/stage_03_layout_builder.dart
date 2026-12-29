import 'package:flutter/material.dart';
import '../constants/student_identity.dart';

class Stage03LayoutBuilderPage extends StatelessWidget {
  const Stage03LayoutBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 3: LayoutBuilder & Breakpoint')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) {
            return CompactLayout(maxWidth: constraints.maxWidth);
          } else if (constraints.maxWidth < 840) {
            return MediumLayout(maxWidth: constraints.maxWidth);
          } else {
            return ExpandedLayout(maxWidth: constraints.maxWidth);
          }
        },
      ),
    );
  }
}

class CompactLayout extends StatelessWidget {
  final double maxWidth;
  const CompactLayout({super.key, required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _headerCard('Compact (< 600 px)', maxWidth, Colors.blue.shade700),
        const SizedBox(height: 12),
        _panel('Panel 1 - Tampilan 1 Kolom Vertikal (Phone)', Colors.blue.shade50),
        const SizedBox(height: 10),
        _panel('Panel 2 - Konten Ringkas', Colors.blue.shade100),
      ],
    );
  }
}

class MediumLayout extends StatelessWidget {
  final double maxWidth;
  const MediumLayout({super.key, required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _headerCard('Medium (600–839 px)', maxWidth, Colors.teal.shade700),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              children: [
                Expanded(child: _panel('Panel Kiri (2 Kolom Tablet Portrait)', Colors.teal.shade50)),
                const SizedBox(width: 12),
                Expanded(child: _panel('Panel Kanan (2 Kolom Tablet Portrait)', Colors.teal.shade100)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ExpandedLayout extends StatelessWidget {
  final double maxWidth;
  const ExpandedLayout({super.key, required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _headerCard('Expanded (>= 840 px)', maxWidth, Colors.indigo.shade700),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              children: [
                Expanded(child: _panel('Sidebar Navigasi (Desktop/Tablet)', Colors.indigo.shade50)),
                const SizedBox(width: 12),
                Expanded(flex: 2, child: _panel('Konten Utama (Multi-Panel)', Colors.indigo.shade100)),
                const SizedBox(width: 12),
                Expanded(child: _panel('Panel Detail / Info', Colors.blue.shade50)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _headerCard(String label, double width, Color color) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
    child: Text(
      '$studentId - $studentName\nKategori: $label (maxWidth: ${width.toStringAsFixed(0)} px)',
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
    ),
  );
}

Widget _panel(String text, Color color) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.black12),
    ),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
  );
}
