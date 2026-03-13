import 'package:flutter/material.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/trust_indicator.dart';
import 'package:intecworks/common/enums/enums.dart';

/// Detailed trust score breakdown.
class TrustScorePage extends StatefulWidget {
  const TrustScorePage({super.key});

  @override
  State<TrustScorePage> createState() => _TrustScorePageState();
}

class _TrustScorePageState extends State<TrustScorePage> {
  bool _loading = true;
  double _score = 0;
  TrustTier _tier = TrustTier.bronze;
  Map<String, dynamic> _breakdown = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final data = await ArtisanAPI.getTrustScore();
      setState(() {
        _score = (data['score'] as num?)?.toDouble() ?? 0;
        _tier = TrustTier.values.firstWhere(
          (e) => e.name == data['tier'],
          orElse: () => TrustTier.bronze,
        );
        _breakdown = Map<String, dynamic>.from(data['breakdown'] ?? {});
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Trust Score'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TrustIndicator(score: _score, tier: _tier),
                const SizedBox(height: 24),

                const Text(
                  'Score Breakdown',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),

                if (_breakdown.isEmpty)
                  const Text(
                    'Detailed breakdown not available yet.',
                    style: TextStyle(color: AppColors.secondaryText),
                  )
                else
                  ..._breakdown.entries.map(
                    (entry) => _BreakdownRow(
                      label: _formatLabel(entry.key),
                      value: (entry.value as num).toDouble(),
                    ),
                  ),
                const SizedBox(height: 24),

                // ── Tier ladder ──
                const Text(
                  'Tier Ladder',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                _TierCard(
                  label: 'Bronze',
                  range: '0 – 40',
                  color: AppColors.tierBronze,
                  active: _tier == TrustTier.bronze,
                ),
                _TierCard(
                  label: 'Silver',
                  range: '41 – 60',
                  color: AppColors.tierSilver,
                  active: _tier == TrustTier.silver,
                ),
                _TierCard(
                  label: 'Gold',
                  range: '61 – 80',
                  color: AppColors.tierGold,
                  active: _tier == TrustTier.gold,
                ),
                _TierCard(
                  label: 'Platinum',
                  range: '81 – 100',
                  color: AppColors.tierPlatinum,
                  active: _tier == TrustTier.platinum,
                ),
              ],
            ),
    );
  }

  String _formatLabel(String key) {
    return key
        .replaceAllMapped(RegExp(r'([A-Z])'), (m) => ' ${m.group(1)}')
        .replaceAll('_', ' ')
        .trim()
        .split(' ')
        .map((w) => w.isNotEmpty ? '${w[0].toUpperCase()}${w.substring(1)}' : w)
        .join(' ');
  }
}

class _BreakdownRow extends StatelessWidget {
  final String label;
  final double value;

  const _BreakdownRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.secondaryText)),
          Text(
            value.toStringAsFixed(1),
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.primaryText,
            ),
          ),
        ],
      ),
    );
  }
}

class _TierCard extends StatelessWidget {
  final String label;
  final String range;
  final Color color;
  final bool active;

  const _TierCard({
    required this.label,
    required this.range,
    required this.color,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: active ? color.withValues(alpha: 0.1) : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: active ? Border.all(color: color, width: 2) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.shield,
                color: active ? color : AppColors.tertiaryText,
              ),
              const SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(
                  fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  color: active ? color : AppColors.secondaryText,
                ),
              ),
            ],
          ),
          Text(
            range,
            style: TextStyle(
              fontSize: 13,
              color: active ? color : AppColors.tertiaryText,
            ),
          ),
        ],
      ),
    );
  }
}
