import 'package:flutter/material.dart';
import 'package:recover_id/features/emergency_plan/ui/emergency_plan_screen.dart';

class AlertDetailScreen extends StatefulWidget {
  const AlertDetailScreen({Key? key}) : super(key: key);

  @override
  _AlertDetailScreenState createState() => _AlertDetailScreenState();
}

class _AlertDetailScreenState extends State<AlertDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flood Alert',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF4F4),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFFFDDDD)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.circle, color: Colors.red, size: 14),
                    SizedBox(width: 8),
                    Text(
                      'Level: High Alert',
                      style: TextStyle(
                        color: Color(0xFFB42318),
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x14000000),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current Conditions',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A274A),
                      ),
                    ),
                    SizedBox(height: 12),
                    _ConditionItem('Heavy rainfall in the last 6 hours'),
                    _ConditionItem('Strong river currents'),
                    _ConditionItem('Water level rising rapidly'),
                    _ConditionItem('Low visibility in affected areas'),
                  ],
                ),
              ),
              const Spacer(),
              const Text(
                'Is this your current location?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A274A),
                ),
              ),
              const SizedBox(height: 14),
              const SizedBox(height: 20),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const EmergencyPlanScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E5FD7),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                '— Powered by AI Risk Analysis —',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF6B7696),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ConditionItem extends StatelessWidget {
  const _ConditionItem(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 8),
            child: Icon(Icons.circle, size: 8, color: Color(0xFF1A274A)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 24,
                color: Color(0xFF1E2A4A),
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
