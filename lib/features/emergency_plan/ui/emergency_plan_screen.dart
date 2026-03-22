import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:recover_id/features/relief_centers/ui/relief_centers_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EmergencyPlanScreen extends StatefulWidget {
  const EmergencyPlanScreen({Key? key}) : super(key: key);

  @override
  _EmergencyPlanScreenState createState() => _EmergencyPlanScreenState();
}

class _EmergencyPlanScreenState extends State<EmergencyPlanScreen> {
  List<_ChecklistItem> _planItems = [];
  List<_ChecklistItem> _conditionItems = [];
  List<String> _aiRecommendations = const [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initDailyChecklist();
  }

  String get _todayKey {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  String get _dayTitle {
    final now = DateTime.now();
    return 'Day Checklist (${now.day}/${now.month}/${now.year})';
  }

  Future<void> _initDailyChecklist() async {
    final prefs = await SharedPreferences.getInstance();
    final savedDay = prefs.getString('smart_plan_day');

    if (savedDay != _todayKey) {
      _planItems = _defaultPlanItems();
      _conditionItems = _defaultConditionItems();
      _rebuildRecommendations();
      await _persistChecklist();
    } else {
      _planItems = _decodeItems(
        prefs.getString('smart_plan_items'),
        fallback: _defaultPlanItems(),
      );
      _conditionItems = _decodeItems(
        prefs.getString('current_condition_items'),
        fallback: _defaultConditionItems(),
      );
      _rebuildRecommendations();
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  List<_ChecklistItem> _defaultPlanItems() {
    return const [
      _ChecklistItem(text: 'Prepare emergency supplies', checked: true),
      _ChecklistItem(text: 'Turn off electricity'),
      _ChecklistItem(text: 'Secure important documents'),
      _ChecklistItem(text: 'Move valuables upstairs'),
    ];
  }

  List<_ChecklistItem> _defaultConditionItems() {
    return const [
      _ChecklistItem(text: 'Water level near house is rising'),
      _ChecklistItem(text: 'Heavy rain is still ongoing'),
      _ChecklistItem(text: 'Family member needs medical support'),
      _ChecklistItem(text: 'Road to main shelter is blocked'),
    ];
  }

  List<_ChecklistItem> _decodeItems(
    String? raw, {
    required List<_ChecklistItem> fallback,
  }) {
    if (raw == null || raw.isEmpty) {
      return List<_ChecklistItem>.from(fallback);
    }

    try {
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map(
            (item) => _ChecklistItem(
              text: (item as Map<String, dynamic>)['text'] as String,
              checked: item['checked'] as bool? ?? false,
            ),
          )
          .toList();
    } catch (_) {
      return List<_ChecklistItem>.from(fallback);
    }
  }

  Future<void> _persistChecklist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('smart_plan_day', _todayKey);
    await prefs.setString('smart_plan_items', _encodeItems(_planItems));
    await prefs.setString(
      'current_condition_items',
      _encodeItems(_conditionItems),
    );
  }

  String _encodeItems(List<_ChecklistItem> items) {
    return jsonEncode(
      items.map((item) => {'text': item.text, 'checked': item.checked}).toList(),
    );
  }

  void _rebuildRecommendations() {
    final activeConditions = _conditionItems
        .where((item) => item.checked)
        .map((item) => item.text.toLowerCase())
        .toList();

    final recommendations = <String>[];

    if (activeConditions.any((item) => item.contains('water level'))) {
      recommendations.add('Prioritize moving electronics and documents to upper floors.');
    }
    if (activeConditions.any((item) => item.contains('heavy rain'))) {
      recommendations.add('Prepare rain gear and avoid crossing flooded roads.');
    }
    if (activeConditions.any((item) => item.contains('medical'))) {
      recommendations.add('Set emergency medicine bag and nearest clinic contact as top priority.');
    }
    if (activeConditions.any((item) => item.contains('blocked'))) {
      recommendations.add('Switch evacuation route to backup road and notify family meeting point.');
    }

    if (recommendations.isEmpty) {
      recommendations.add(
        'No critical condition selected. Keep daily checklist updated for accurate AI recommendations.',
      );
    }

    _aiRecommendations = recommendations;
  }

  Future<void> _togglePlanItem(int index) async {
    setState(() {
      _planItems[index] = _ChecklistItem(
        text: _planItems[index].text,
        checked: !_planItems[index].checked,
      );
    });
    await _persistChecklist();
  }

  Future<void> _toggleConditionItem(int index) async {
    setState(() {
      _conditionItems[index] = _ChecklistItem(
        text: _conditionItems[index].text,
        checked: !_conditionItems[index].checked,
      );
      _rebuildRecommendations();
    });
    await _persistChecklist();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Smart Action Plan',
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
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        _dayTitle,
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF4B6294),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _ChecklistSectionCard(
                        title: 'Smart Action Plan',
                        items: _planItems,
                        onTapItem: _togglePlanItem,
                      ),
                      const SizedBox(height: 12),
                      _ChecklistSectionCard(
                        title: 'Kondisi Terkini Pengguna (Untuk Analisis AI)',
                        items: _conditionItems,
                        onTapItem: _toggleConditionItem,
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x15000000),
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Rekomendasi Otomatis (AI)',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1B274A),
                              ),
                            ),
                            const SizedBox(height: 8),
                            ..._aiRecommendations.map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(top: 7),
                                      child: Icon(
                                        Icons.circle,
                                        size: 7,
                                        color: Color(0xFF2E5FD7),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        item,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          color: Color(0xFF223055),
                                          height: 1.3,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        height: 52,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF2E5FD7), Color(0xFF6BA0FF)],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => const ReliefCentersScreen(),
                                ),
                              );
                            },
                            icon: const Icon(Icons.location_on_outlined),
                            label: const Text(
                              'Find Nearby Shelters',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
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

class _ChecklistSectionCard extends StatelessWidget {
  const _ChecklistSectionCard({
    required this.title,
    required this.items,
    required this.onTapItem,
  });

  final String title;
  final List<_ChecklistItem> items;
  final Future<void> Function(int index) onTapItem;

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
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1B274A),
            ),
          ),
          const SizedBox(height: 10),
          ...List.generate(
            items.length,
            (index) => Padding(
              padding: EdgeInsets.only(bottom: index == items.length - 1 ? 0 : 12),
              child: _ChecklistTile(
                item: items[index],
                onTap: () {
                  onTapItem(index);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChecklistTile extends StatelessWidget {
  const _ChecklistTile({required this.item, required this.onTap});

  final _ChecklistItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Row(
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: item.checked
                  ? const Color(0xFF4D96F0)
                  : Colors.transparent,
              border: Border.all(
                color: item.checked
                    ? const Color(0xFF4D96F0)
                    : const Color(0xFF8EA0C9),
                width: 1.5,
              ),
            ),
            child: item.checked
                ? const Icon(Icons.check, size: 16, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              item.text,
              style: const TextStyle(
                fontSize: 17,
                color: Color(0xFF223055),
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChecklistItem {
  const _ChecklistItem({required this.text, this.checked = false});

  final String text;
  final bool checked;
}
