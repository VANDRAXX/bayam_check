import 'dart:convert';
import 'dart:typed_data';

class DiseaseInfo {
  final String id;
  final String name;
  final String scientificName;
  final String severity;
  final String shortTag;
  final String description;
  final List<String> symptoms;
  final List<String> treatments;

  const DiseaseInfo({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.severity,
    required this.shortTag,
    required this.description,
    required this.symptoms,
    required this.treatments,
  });

  static const List<DiseaseInfo> catalog = [
    DiseaseInfo(
      id: 'sehat',
      name: 'Daun Sehat',
      scientificName: 'Amaranthus spp. (Normal)',
      severity: 'Aman',
      shortTag: 'Kondisi Optimal',
      description:
          'Daun bayam tumbuh normal dengan jaringan klorofil merata dan bebas infeksi jamur maupun serangan hama.',
      symptoms: [
        'Warna hijau segar merata di seluruh permukaan daun',
        'Tekstur daun mulus tanpa bercak cokelat atau serbuk putih',
        'Tulang daun kokoh dan tidak menggulung',
      ],
      treatments: [
        'Lanjutkan penyiraman rutin pada pagi dan sore hari',
        'Berikan pupuk organik cair atau NPK seimbang sesuai umur tanam',
        'Bersihkan gulma di sekitar bedengan secara berkala',
      ],
    ),
    DiseaseInfo(
      id: 'bercak_daun',
      name: 'Bercak Daun',
      scientificName: 'Alternaria alternata / Cercospora',
      severity: 'Sedang - Tinggi',
      shortTag: 'Infeksi Jamur',
      description:
          'Penyakit jamur yang memicu bercak nekrotik bulat dan menyebar cepat saat kelembapan kebun tinggi.',
      symptoms: [
        'Bercak bulat kecil cokelat keabu-abuan pada helai daun',
        'Pinggiran bercak dikelilingi lingkaran kuning (halo)',
        'Bercak menyatu hingga daun mengering dan rontok',
      ],
      treatments: [
        'Petik dan musnahkan daun bergejala agar spora tidak menyebar',
        'Hindari menyiram langsung dari atas daun; siram ke area perakaran',
        'Aplikasikan fungisida nabati (ekstrak mimba/bawang putih) atau mankozeb sesuai dosis',
      ],
    ),
    DiseaseInfo(
      id: 'karat_putih',
      name: 'Karat Putih',
      scientificName: 'Albugo occidentalis',
      severity: 'Tinggi',
      shortTag: 'Pustula Putih',
      description:
          'Infeksi patogen yang membentuk bintil putih menyerupai tepung pada bagian bawah daun bayam.',
      symptoms: [
        'Bintik kuning pucat muncul di permukaan atas daun',
        'Terdapat bintil putih menonjol (pustula) di sisi balik daun',
        'Helai daun mengeriting dan pertumbuhan tanaman kerdil',
      ],
      treatments: [
        'Cabut tanaman yang terinfeksi berat dan jauhkan dari lahan',
        'Atur jarak tanam supaya sirkulasi udara antar tanaman lancar',
        'Lakukan rotasi tanaman non-bayam selama 1–2 musim tanam',
      ],
    ),
    DiseaseInfo(
      id: 'kerusakan_hama',
      name: 'Kerusakan Hama',
      scientificName: 'Spodoptera litura / Tetranychus',
      severity: 'Sedang',
      shortTag: 'Ulat & Tungau',
      description:
          'Kerusakan fisik jaringan daun akibat gigitan ulat grayak atau isapan tungau pada cuaca kering.',
      symptoms: [
        'Daun berlubang tidak beraturan atau tersisa tulang daun',
        'Muncul bintik keperakan dan jaring halus di balik daun',
        'Ditemukan kotoran ulat di sekitar pucuk bayam',
      ],
      treatments: [
        'Ambil ulat secara manual pada pagi atau sore hari',
        'Pasang perangkap likat kuning (yellow sticky trap) di sekitar lahan',
        'Semprot pestisida nabati berbahan azadirachtin atau Bacillus thuringiensis',
      ],
    ),
  ];

  static DiseaseInfo findByLabel(String label) {
    final lower = label.toLowerCase();
    return catalog.firstWhere(
      (item) =>
          lower.contains(item.id) || lower.contains(item.name.toLowerCase()),
      orElse: () => catalog.first,
    );
  }
}

class ScanHistoryItem {
  final String id;
  final String imageBase64;
  final String label;
  final double confidence;
  final int inferenceMs;
  final double memoryMb;
  final DateTime timestamp;

  ScanHistoryItem({
    required this.id,
    required this.imageBase64,
    required this.label,
    required this.confidence,
    required this.inferenceMs,
    required this.memoryMb,
    required this.timestamp,
  });

  Uint8List get imageBytes => base64Decode(imageBase64);

  Map<String, dynamic> toJson() => {
        'id': id,
        'imageBase64': imageBase64,
        'label': label,
        'confidence': confidence,
        'inferenceMs': inferenceMs,
        'memoryMb': memoryMb,
        'timestamp': timestamp.toIso8601String(),
      };

  factory ScanHistoryItem.fromJson(Map<String, dynamic> json) {
    return ScanHistoryItem(
      id: json['id'],
      imageBase64: json['imageBase64'] ?? '',
      label: json['label'],
      confidence: (json['confidence'] as num).toDouble(),
      inferenceMs: json['inferenceMs'] as int,
      memoryMb: (json['memoryMb'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}