import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/disease_model.dart';

class HomeTab extends StatelessWidget {
  final VoidCallback onCameraTap;
  final VoidCallback onGalleryTap;
  final VoidCallback onSeeCatalogTap;

  const HomeTab({
    super.key,
    required this.onCameraTap,
    required this.onGalleryTap,
    required this.onSeeCatalogTap,
  });

  @override
  Widget build(BuildContext context) {
    const forest = Color(0xFF143628);
    const sageSurface = Color(0xFFE5EAE1);
    const terracotta = Color(0xFFC85A32);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 110),
        children: [
          // Top Editorial Header
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Color(0xFF2E7D32),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'TFLITE OFFLINE ENGINE • READY',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                  color: const Color(0xFF4A5D52),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'BayamCheck.',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.2,
              height: 1.05,
              color: forest,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Diagnostik patologi daun bayam langsung di lahan tanpa koneksi internet.',
            style: TextStyle(
              fontSize: 14,
              height: 1.45,
              color: Color(0xFF526359),
            ),
          ),
          const SizedBox(height: 24),

          // Primary Focal Point: Botanical Viewfinder Scanner Box
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: forest,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Viewfinder Reticle Area
                Container(
                  height: 148,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1C4735),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Stack(
                    children: [
                      // Corner brackets
                      const Positioned(
                        top: 14,
                        left: 14,
                        child: _CornerBracket(top: true, left: true),
                      ),
                      const Positioned(
                        top: 14,
                        right: 14,
                        child: _CornerBracket(top: true, left: false),
                      ),
                      const Positioned(
                        bottom: 14,
                        left: 14,
                        child: _CornerBracket(top: false, left: true),
                      ),
                      const Positioned(
                        bottom: 14,
                        right: 14,
                        child: _CornerBracket(top: false, left: false),
                      ),
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.eco_outlined,
                              size: 40,
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Posisikan 1 helai daun di tengah bingkai',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.78),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: ElevatedButton.icon(
                        onPressed: onCameraTap,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD8E8D4),
                          foregroundColor: forest,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        icon: const Icon(Icons.camera_alt_rounded, size: 20),
                        label: const Text(
                          'Ambil Foto',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: OutlinedButton.icon(
                        onPressed: onGalleryTap,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: 0.28),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        icon: const Icon(Icons.photo_outlined, size: 20),
                        label: const Text(
                          'Galeri',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          // Section Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              const Text(
                'Indeks Patologi Bayam',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
              GestureDetector(
                onTap: onSeeCatalogTap,
                child: const Text(
                  'Buka Katalog →',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: terracotta,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Clean Editorial List (No heavy box borders)
          ...DiseaseInfo.catalog.asMap().entries.map((entry) {
            final idx = entry.key;
            final item = entry.value;
            final isHealthy = item.id == 'sehat';

            return Column(
              children: [
                InkWell(
                  onTap: onSeeCatalogTap,
                  borderRadius: BorderRadius.circular(14),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isHealthy
                                ? sageSurface
                                : terracotta.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Text(
                            '0${idx + 1}',
                            style: GoogleFonts.jetBrainsMono(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              color: isHealthy ? forest : terracotta,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.scientificName,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontStyle: FontStyle.italic,
                                  color: Color(0xFF64756B),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: isHealthy
                                ? sageSurface
                                : terracotta.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            item.severity,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: isHealthy ? forest : terracotta,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (idx < DiseaseInfo.catalog.length - 1)
                  Divider(
                    height: 1,
                    color: forest.withValues(alpha: 0.08),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _CornerBracket extends StatelessWidget {
  final bool top;
  final bool left;

  const _CornerBracket({required this.top, required this.left});

  @override
  Widget build(BuildContext context) {
    const side = BorderSide(color: Color(0xFFD8E8D4), width: 2.5);
    return Container(
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        border: Border(
          top: top ? side : BorderSide.none,
          bottom: !top ? side : BorderSide.none,
          left: left ? side : BorderSide.none,
          right: !left ? side : BorderSide.none,
        ),
      ),
    );
  }
}