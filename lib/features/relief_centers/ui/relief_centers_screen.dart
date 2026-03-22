import 'package:flutter/material.dart';
import 'package:recover_id/features/maps_direction/ui/maps_direction_screen.dart';

class ReliefCentersScreen extends StatefulWidget {
  const ReliefCentersScreen({Key? key}) : super(key: key);

  @override
  _ReliefCentersScreenState createState() => _ReliefCentersScreenState();
}

class _ReliefCentersScreenState extends State<ReliefCentersScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Nearby Relief Centers',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1B274A),
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF9FBFF), Color(0xFFEAF1FF)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _MapPreviewCard(),
                const SizedBox(height: 12),
                _ReliefCenterCard(
                  title: 'Bangkit Relief Post',
                  distance: '500 m away',
                  onPressed: _goToMapsDirection,
                ),
                const SizedBox(height: 12),
                _ReliefCenterCard(
                  title: 'Siaga Relief Post',
                  distance: '1.2 km away',
                  onPressed: _goToMapsDirection,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _goToMapsDirection() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const MapsDirectionScreen()));
  }
}

class _MapPreviewCard extends StatelessWidget {
  const _MapPreviewCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: const Color(0xFFDFE6F4),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          children: [
            Positioned.fill(child: Container(color: const Color(0xFFD6DFEE))),
            Positioned(
              top: 30,
              left: -20,
              right: -20,
              child: Container(height: 14, color: const Color(0xFFC5D3EB)),
            ),
            Positioned(
              top: 95,
              left: -20,
              right: -20,
              child: Container(height: 16, color: const Color(0xFFB8CAE8)),
            ),
            Positioned(
              top: 0,
              bottom: 0,
              left: 90,
              child: Container(width: 12, color: const Color(0xFFC7D6ED)),
            ),
            Positioned(
              top: 0,
              bottom: 0,
              right: 96,
              child: Container(width: 10, color: const Color(0xFFC9D8EE)),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReliefCenterCard extends StatelessWidget {
  const _ReliefCenterCard({
    required this.title,
    required this.distance,
    required this.onPressed,
  });

  final String title;
  final String distance;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x15000000),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.location_on_rounded,
                color: Color(0xFF3469D8),
                size: 24,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B274A),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 32),
            child: Text(
              distance,
              style: const TextStyle(fontSize: 20, color: Color(0xFF3E4D74)),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2E5FD7), Color(0xFF6BA0FF)],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: ElevatedButton(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Get Directions',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
