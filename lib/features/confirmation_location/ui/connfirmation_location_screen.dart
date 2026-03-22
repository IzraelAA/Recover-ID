import 'package:flutter/material.dart';
import 'package:recover_id/features/alert_detail/ui/alert_detail_screen.dart';
import 'package:recover_id/features/auth/ui/profile_dashboard_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class ConnfirmationLocationScreen extends StatefulWidget {
  const ConnfirmationLocationScreen({Key? key}) : super(key: key);

  @override
  _ConnfirmationLocationScreenState createState() =>
      _ConnfirmationLocationScreenState();
}

class _ConnfirmationLocationScreenState
    extends State<ConnfirmationLocationScreen> {
  String _selectedLocation = 'Kanor';

  _LocationRiskProfile get _riskProfile =>
      _LocationRiskProfile.fromLocation(_selectedLocation);

  Future<void> _changeLocationFromMaps() async {
    final controller = TextEditingController(text: _selectedLocation);
    final String? newLocation = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Ubah Lokasi'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: 'Contoh: Bojonegoro',
              labelText: 'Lokasi',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                final value = controller.text.trim();
                if (value.isEmpty) {
                  return;
                }
                Navigator.of(context).pop(value);
              },
              child: const Text('Gunakan Lokasi'),
            ),
          ],
        );
      },
    );

    if (newLocation == null || newLocation.isEmpty) {
      return;
    }

    setState(() {
      _selectedLocation = newLocation;
    });

    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(newLocation)}',
    );
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal membuka Google Maps.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Location Risk',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1B274A),
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const ProfileDashboardScreen(),
                ),
              );
            },
            icon: const Icon(Icons.person_outline_rounded),
            color: const Color(0xFF1B274A),
            tooltip: 'Profile Dashboard',
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF8FAFF), Color(0xFFE8F0FF)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFCCE0FF),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.72),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          color: Color(0xFF3D82D6),
                          size: 24,
                        ),
                        SizedBox(width: 10),
                        Text(
                          _selectedLocation,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1E2A4A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: _changeLocationFromMaps,
                    icon: const Icon(Icons.map_outlined),
                    label: const Text(
                      'Ubah Lokasi via Google Maps',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E5FD7),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x12000000),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Risk Levels for $_selectedLocation',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1B274A),
                        ),
                      ),
                      SizedBox(height: 12),
                      _RiskRow(item: _riskProfile.risks[0]),
                      Divider(color: Color(0xFFE5E9F4), height: 14),
                      _RiskRow(item: _riskProfile.risks[1]),
                      Divider(color: Color(0xFFE5E9F4), height: 14),
                      _RiskRow(item: _riskProfile.risks[2]),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x12000000),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.lightbulb_rounded,
                            color: Color(0xFF3B82D7),
                            size: 26,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'AI Summary',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1B274A),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Divider(color: Color(0xFFE5E9F4), height: 10),
                      SizedBox(height: 8),
                      Text(
                        _riskProfile.summary,
                        style: TextStyle(
                          fontSize: 18,
                          height: 1.35,
                          color: Color(0xFF1E2A4A),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  height: 62,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2E5FD7), Color(0xFF6BA0FF)],
                      ),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x22000000),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const AlertDetailScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: const Text(
                        'I Am Affected',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RiskRow extends StatelessWidget {
  const _RiskRow({required this.item});

  final _RiskItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(color: item.iconBg, shape: BoxShape.circle),
          child: Icon(item.icon, color: Colors.white, size: 19),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            item.label,
            style: const TextStyle(
              fontSize: 18,
              color: Color(0xFF24335A),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
          decoration: BoxDecoration(
            color: item.levelBg,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            item.level,
            style: TextStyle(
              color: item.levelTextColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _LocationRiskProfile {
  const _LocationRiskProfile({required this.risks, required this.summary});

  final List<_RiskItem> risks;
  final String summary;

  static _LocationRiskProfile fromLocation(String location) {
    final normalized = location.toLowerCase();

    if (normalized.contains('kanor') ||
        normalized.contains('bojonegoro') ||
        normalized.contains('bengawan')) {
      return _LocationRiskProfile(
        risks: [
          _RiskItem.flood('High'),
          _RiskItem.earthquake('Low'),
          _RiskItem.landslide('Moderate'),
        ],
        summary:
            'Wilayah ini memiliki potensi banjir tinggi saat hujan deras. Siapkan jalur evakuasi dan dokumen penting di tempat aman.',
      );
    }

    if (normalized.contains('bandung') ||
        normalized.contains('malang') ||
        normalized.contains('bogor')) {
      return _LocationRiskProfile(
        risks: [
          _RiskItem.flood('Moderate'),
          _RiskItem.earthquake('Low'),
          _RiskItem.landslide('High'),
        ],
        summary:
            'Area ini relatif lebih rentan longsor di lereng dan curah hujan tinggi. Prioritaskan kesiapan rute evakuasi alternatif.',
      );
    }

    return _LocationRiskProfile(
      risks: [
        _RiskItem.flood('Moderate'),
        _RiskItem.earthquake('Moderate'),
        _RiskItem.landslide('Low'),
      ],
      summary:
          'Risiko bencana berada pada tingkat campuran. Lanjutkan pemantauan cuaca, simpan kontak darurat, dan perbarui checklist harian.',
    );
  }
}

class _RiskItem {
  const _RiskItem({
    required this.icon,
    required this.iconBg,
    required this.label,
    required this.level,
    required this.levelTextColor,
    required this.levelBg,
  });

  _RiskItem.flood(String level)
    : icon = Icons.water_drop,
      iconBg = const Color(0xFFE95563),
      label = 'Flood:',
      level = level,
      levelTextColor = _RiskItem._riskText(level),
      levelBg = _RiskItem._riskBg(level);

  _RiskItem.earthquake(String level)
    : icon = Icons.waves,
      iconBg = const Color(0xFFE8AF58),
      label = 'Earthquake:',
      level = level,
      levelTextColor = _RiskItem._riskText(level),
      levelBg = _RiskItem._riskBg(level);

  _RiskItem.landslide(String level)
    : icon = Icons.terrain_rounded,
      iconBg = const Color(0xFFE39B2F),
      label = 'Landslide:',
      level = level,
      levelTextColor = _RiskItem._riskText(level),
      levelBg = _RiskItem._riskBg(level);

  final IconData icon;
  final Color iconBg;
  final String label;
  final String level;
  final Color levelTextColor;
  final Color levelBg;

  static Color _riskText(String level) {
    switch (level) {
      case 'High':
        return const Color(0xFFC93745);
      case 'Moderate':
        return const Color(0xFFB5761B);
      default:
        return const Color(0xFF2D7A4B);
    }
  }

  static Color _riskBg(String level) {
    switch (level) {
      case 'High':
        return const Color(0xFFFFE4E7);
      case 'Moderate':
        return const Color(0xFFF7E8D0);
      default:
        return const Color(0xFFE3F5EA);
    }
  }
}
