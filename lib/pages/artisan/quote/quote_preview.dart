import 'package:flutter/material.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/info_row.dart';

/// Read-only preview of the quote before submission.
class QuotePreviewPage extends StatelessWidget {
  final Quote quote;

  const QuotePreviewPage({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    final laborItems = quote.items
        .where((i) => i.type == QuoteItemType.labor)
        .toList();
    final materialItems = quote.items
        .where((i) => i.type == QuoteItemType.material)
        .toList();

    double laborTotal = laborItems.fold(0, (s, i) => s + i.totalPrice);
    double materialTotal = materialItems.fold(0, (s, i) => s + i.totalPrice);
    double total = laborTotal + materialTotal;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Quote Preview'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Labor items ──
          if (laborItems.isNotEmpty) ...[
            const Text(
              'Labor',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            ...laborItems.map((item) => _ItemRow(item: item)),
            InfoRow(
              label: 'Labor Total',
              value: 'R ${laborTotal.toStringAsFixed(2)}',
              valueColor: AppColors.primary,
            ),
            const Divider(height: 24),
          ],

          // ── Material items ──
          if (materialItems.isNotEmpty) ...[
            const Text(
              'Materials',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            ...materialItems.map((item) => _ItemRow(item: item)),
            InfoRow(
              label: 'Material Total',
              value: 'R ${materialTotal.toStringAsFixed(2)}',
              valueColor: AppColors.primary,
            ),
            const Divider(height: 24),
          ],

          // ── Grand total ──
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Grand Total',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                Text(
                  'R ${total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ── Timeline & Notes ──
          if (quote.timeline != null && quote.timeline!.isNotEmpty)
            InfoRow(label: 'Timeline', value: quote.timeline!),
          if (quote.notes != null && quote.notes!.isNotEmpty)
            InfoRow(label: 'Notes', value: quote.notes!),
          const SizedBox(height: 24),

          // ── Actions ──
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Edit'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // Pop back with a "submit" flag so create screen can fire BLoC submit
                    Navigator.pop(context, true);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Submit Quote'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ItemRow extends StatelessWidget {
  final QuoteItem item;
  const _ItemRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              item.description,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Text(
            '${item.quantity} x R${item.unitPrice.toStringAsFixed(2)}',
            style: const TextStyle(
              color: AppColors.secondaryText,
              fontSize: 13,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'R ${item.totalPrice.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
