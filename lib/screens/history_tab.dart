import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/disease_model.dart';
import '../services/history_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final HistoryService _historyService = HistoryService();
  List<ScanHistoryItem> _items = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final list = await _historyService.getHistory();
    if (mounted) setState(() => _items = list);
  }

  @override
  Widget build(BuildContext context) {
    const forest = Color(0xFF143628);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 110),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Log Deteksi.',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1,
                  color: forest,
                ),
              ),
              if (_items.isNotEmpty)
                IconButton(
                  tooltip: 'Bersihkan Log',
                  onPressed: () async {
                    await _historyService.clearHistory();
                    _loadData();
                  },
                  icon: const Icon(Icons.delete_outline_rounded, color: forest),
                ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Catatan hasil klasifikasi beserta telemetri inferensi lokal.',
            style: TextStyle(fontSize: 13.5, color: Color(0xFF526359)),
          ),
          const SizedBox(height: 20),
          if (_items.isEmpty)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 48),
              alignment: Alignment.center,
              child: const Text(
                'Belum ada sampel daun yang dipindai.',
                style: TextStyle(color: Color(0xFF64756B)),
              ),
            )
          else
            ..._items.map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAE6DD),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: item.imageBase64.isNotEmpty
                          ? Image.memory(
                              item.imageBytes,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            )
                          : const Icon(Icons.eco, size: 40),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.label,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${(item.confidence * 100).toStringAsFixed(1)}% • '
                            '${item.inferenceMs}ms • ${item.memoryMb}MB',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: forest,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            DateFormat('dd MMM yyyy, HH:mm')
                                .format(item.timestamp),
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: Color(0xFF64756B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}