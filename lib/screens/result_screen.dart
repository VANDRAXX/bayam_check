import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/disease_model.dart';
import '../services/tflite_service.dart';

class ResultScreen extends StatelessWidget {
  final Uint8List imageBytes;
  final InferenceResult result;

  const ResultScreen({
    super.key,
    required this.imageBytes,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    final disease = DiseaseInfo.findByLabel(result.label);
    final isHealthy = disease.id == 'sehat';
    const forest = Color(0xFF143628);
    const terracotta = Color(0xFFC85A32);
    final accent = isHealthy ? forest : terracotta;
    final targetMet = result.latencyMs < 2000;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(title: const Text('Laporan Diagnosis')),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(22, 8, 22, 32),
          children: [
            // Image with subtle overlay tag
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.memory(
                    imageBytes,
                    height: 240,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 14,
                  left: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: accent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      isHealthy ? 'KONDISI SEHAT' : 'TERDETEKSI PATOGEN',
                      style: GoogleFonts.jetBrainsMono(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Title & Confidence Score
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        disease.name,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.8,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        disease.scientificName,
                        style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 13.5,
                          color: Color(0xFF5D6E64),
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${(result.confidence * 100).toStringAsFixed(1)}%',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: accent,
                      ),
                    ),
                    const Text(
                      'Confidence',
                      style: TextStyle(fontSize: 11, color: Color(0xFF5D6E64)),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              disease.description,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Color(0xFF2D3B33),
              ),
            ),
            const SizedBox(height: 22),

            // Telemetry Strip (Monospace Instrument Style)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE5EAE1),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _MetricColumn(
                      label: 'LATENSI INFERENSI',
                      value: '${result.latencyMs} ms',
                      sub: targetMet ? 'Target <2000ms OK' : 'Melebihi target',
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 42,
                    color: forest.withValues(alpha: 0.15),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _MetricColumn(
                      label: 'MEMORI RUNTIME',
                      value: '${result.memoryRssMb} MB',
                      sub: result.isPrototypeMode ? 'Mode Simulasi' : 'TFLite Native',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // Clean Tab Section
            TabBar(
              labelColor: forest,
              unselectedLabelColor: const Color(0xFF7B8B82),
              indicatorColor: forest,
              indicatorWeight: 2.5,
              labelStyle: const TextStyle(fontWeight: FontWeight.w700),
              tabs: const [
                Tab(text: 'Tindakan Penanganan'),
                Tab(text: 'Identifikasi Gejala'),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 190,
              child: TabBarView(
                children: [
                  ListView(
                    physics: const NeverScrollableScrollPhysics(),
                    children: disease.treatments
                        .asMap()
                        .entries
                        .map((e) => _StepRow(
                              index: e.key + 1,
                              text: e.value,
                              accent: forest,
                            ))
                        .toList(),
                  ),
                  ListView(
                    physics: const NeverScrollableScrollPhysics(),
                    children: disease.symptoms
                        .asMap()
                        .entries
                        .map((e) => _StepRow(
                              index: e.key + 1,
                              text: e.value,
                              accent: terracotta,
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricColumn extends StatelessWidget {
  final String label;
  final String value;
  final String sub;

  const _MetricColumn({
    required this.label,
    required this.value,
    required this.sub,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.jetBrainsMono(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF526359),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.jetBrainsMono(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF143628),
          ),
        ),
        Text(
          sub,
          style: const TextStyle(fontSize: 11.5, color: Color(0xFF526359)),
        ),
      ],
    );
  }
}

class _StepRow extends StatelessWidget {
  final int index;
  final String text;
  final Color accent;

  const _StepRow({
    required this.index,
    required this.text,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '0$index.',
            style: GoogleFonts.jetBrainsMono(
              fontWeight: FontWeight.w700,
              fontSize: 12.5,
              color: accent,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13.5, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}