import 'package:flutter/material.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/info_row.dart';

class ClientPaymentDetailPage extends StatelessWidget {
  final PaymentRecord payment;
  const ClientPaymentDetailPage({super.key, required this.payment});

  Color _statusColor() {
    switch (payment.status) {
      case 'completed':
        return AppColors.success;
      case 'pending':
        return AppColors.warning;
      case 'failed':
        return AppColors.error;
      case 'refunded':
        return AppColors.info;
      default:
        return AppColors.tertiaryText;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Payment Details'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Amount highlight ──
          Container(
            padding: const EdgeInsets.symmetric(vertical: 32),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Text(
                  'Amount',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 8),
                Text(
                  'R${payment.amount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _statusColor().withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    payment.status.toUpperCase(),
                    style: TextStyle(
                      color: _statusColor(),
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── Details card ──
          Container(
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Transaction Details',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const Divider(height: 24),
                InfoRow(label: 'Payment ID', value: payment.id),
                InfoRow(label: 'Job ID', value: payment.jobId),
                InfoRow(label: 'Method', value: payment.method.toUpperCase()),
                if (payment.reference != null && payment.reference!.isNotEmpty)
                  InfoRow(label: 'Reference', value: payment.reference!),
                InfoRow(
                  label: 'Date',
                  value:
                      '${payment.createdAt.day}/${payment.createdAt.month}/${payment.createdAt.year}  ${payment.createdAt.hour}:${payment.createdAt.minute.toString().padLeft(2, '0')}',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
