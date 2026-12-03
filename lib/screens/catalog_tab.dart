import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/disease_model.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const forest = Color(0xFF143628);
    const terracotta = Color(0xFFC85A32);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 110),
        children: [
          const Text(
            'Katalog Patologi.',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
              color: forest,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Referensi visual gejala & protokol penanganan daun bayam.',
            style: TextStyle(fontSize: 13.5, color: Color(0xFF526359)),
          ),
          const SizedBox(height: 20),
          ...DiseaseInfo.catalog.asMap().entries.map((entry) {
            final idx = entry.key;
            final item = entry.value;
            final isHealthy = item.id == 'sehat';

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFEAE6DD),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                  childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
                  leading: Text(
                    '0${idx + 1}',
                    style: GoogleFonts.jetBrainsMono(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: isHealthy ? forest : terracotta,
                    ),
                  ),
                  title: Text(
                    item.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    '${item.scientificName} • ${item.severity}',
                    style: const TextStyle(fontSize: 12),
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        item.description,
                        style: const TextStyle(height: 1.45, fontSize: 13.5),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Gejala Klinis:',
                        style: TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 13),
                      ),
                    ),
                    const SizedBox(height: 4),
                    ...item.symptoms.map((s) => Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 3),
                            child: Text('• $s', style: const TextStyle(fontSize: 13)),
                          ),
                        )),
                    const SizedBox(height: 10),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Penanganan:',
                        style: TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 13),
                      ),
                    ),
                    const SizedBox(height: 4),
                    ...item.treatments.map((t) => Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 3),
                            child: Text('• $t', style: const TextStyle(fontSize: 13)),
                          ),
                        )),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}