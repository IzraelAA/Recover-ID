import 'package:flutter/material.dart';

class MapsDirectionScreen extends StatefulWidget {
  const MapsDirectionScreen({Key? key}) : super(key: key);

  @override
  _MapsDirectionScreenState createState() => _MapsDirectionScreenState();
}

class _MapsDirectionScreenState extends State<MapsDirectionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF8FAFF), Color(0xFFE8F0FF)],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                left: -60,
                right: -60,
                bottom: 180,
                child: Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCADCFB).withOpacity(0.35),
                    borderRadius: BorderRadius.circular(140),
                  ),
                ),
              ),
              Positioned(
                left: -80,
                right: -80,
                bottom: 120,
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD7E6FF).withOpacity(0.4),
                    borderRadius: BorderRadius.circular(160),
                  ),
                ),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    _GoogleLikePin(),
                    SizedBox(height: 26),
                    Text(
                      'Opening Google Maps...',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF5A6A8F),
                      ),
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      width: 32,
                      height: 32,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        color: Color(0xFFAEC7F8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoogleLikePin extends StatelessWidget {
  const _GoogleLikePin();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 116,
      height: 126,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            bottom: 0,
            child: Transform.rotate(
              angle: 0.65,
              child: Container(
                width: 46,
                height: 60,
                decoration: const BoxDecoration(
                  color: Color(0xFF34A853),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                    bottomRight: Radius.circular(30),
                    bottomLeft: Radius.circular(30),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 10,
            child: SizedBox(
              width: 92,
              height: 92,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    left: 22,
                    child: _ColorArc(
                      color: const Color(0xFF4285F4),
                      radius: 46,
                      startAngle: 5.45,
                    ),
                  ),
                  Positioned(
                    top: 20,
                    right: 0,
                    child: _ColorArc(
                      color: const Color(0xFF34A853),
                      radius: 36,
                      startAngle: 0.8,
                    ),
                  ),
                  Positioned(
                    left: 10,
                    bottom: 8,
                    child: _ColorArc(
                      color: const Color(0xFFFBBC05),
                      radius: 34,
                      startAngle: 2.5,
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: 24,
                    child: _ColorArc(
                      color: const Color(0xFFEA4335),
                      radius: 30,
                      startAngle: 3.3,
                    ),
                  ),
                  const Center(
                    child: CircleAvatar(
                      radius: 13,
                      backgroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ColorArc extends StatelessWidget {
  const _ColorArc({
    required this.color,
    required this.radius,
    required this.startAngle,
  });

  final Color color;
  final double radius;
  final double startAngle;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: startAngle,
      child: Container(
        width: radius,
        height: radius,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(radius),
            topRight: Radius.circular(radius),
            bottomRight: Radius.circular(radius),
          ),
        ),
      ),
    );
  }
}
