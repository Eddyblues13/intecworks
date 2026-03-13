import 'package:flutter/material.dart';
import 'package:intecworks/common/values/colors.dart';

/// Wallet balance card displayed on earnings screens.
class WalletCard extends StatelessWidget {
  final double balance;
  final double pendingPayout;
  final VoidCallback? onViewHistory;

  const WalletCard({
    super.key,
    required this.balance,
    this.pendingPayout = 0.0,
    this.onViewHistory,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Available Balance',
            style: TextStyle(fontSize: 14, color: Colors.white70),
          ),
          const SizedBox(height: 4),
          Text(
            'R ${balance.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          if (pendingPayout > 0) ...[
            const SizedBox(height: 8),
            Text(
              'Pending payout: R ${pendingPayout.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 13, color: Colors.white60),
            ),
          ],
          if (onViewHistory != null) ...[
            const SizedBox(height: 16),
            GestureDetector(
              onTap: onViewHistory,
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'View Transaction History',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.white70,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward, size: 16, color: Colors.white),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
