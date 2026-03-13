import 'package:flutter/material.dart';
import 'package:intecworks/common/enums/enums.dart';
import 'package:intecworks/common/values/colors.dart';

/// Displays trust score and tier badge for an artisan.
class TrustIndicator extends StatelessWidget {
  final double score;
  final TrustTier tier;

  const TrustIndicator({super.key, required this.score, required this.tier});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // ── Score circle ──
          SizedBox(
            width: 64,
            height: 64,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: score / 100,
                  strokeWidth: 6,
                  backgroundColor: AppColors.divider,
                  valueColor: AlwaysStoppedAnimation<Color>(_tierColor(tier)),
                ),
                Text(
                  '${score.toInt()}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: _tierColor(tier),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),

          // ── Tier info ──
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _tierLabel(tier),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: _tierColor(tier),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _tierDescription(tier),
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),

          Icon(Icons.chevron_right, color: AppColors.tertiaryText),
        ],
      ),
    );
  }

  static Color _tierColor(TrustTier tier) {
    switch (tier) {
      case TrustTier.bronze:
        return AppColors.tierBronze;
      case TrustTier.silver:
        return AppColors.tierSilver;
      case TrustTier.gold:
        return AppColors.tierGold;
      case TrustTier.platinum:
        return AppColors.tierPlatinum;
    }
  }

  static String _tierLabel(TrustTier tier) {
    switch (tier) {
      case TrustTier.bronze:
        return 'Bronze Tier';
      case TrustTier.silver:
        return 'Silver Tier';
      case TrustTier.gold:
        return 'Gold Tier';
      case TrustTier.platinum:
        return 'Platinum Tier';
    }
  }

  static String _tierDescription(TrustTier tier) {
    switch (tier) {
      case TrustTier.bronze:
        return 'Complete more jobs to rank up';
      case TrustTier.silver:
        return 'Good standing — keep it up!';
      case TrustTier.gold:
        return 'Top artisan — priority matching';
      case TrustTier.platinum:
        return 'Elite artisan — highest trust level';
    }
  }
}
