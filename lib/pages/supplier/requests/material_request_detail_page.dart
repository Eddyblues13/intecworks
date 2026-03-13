import 'package:flutter/material.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/widgets.dart';

class MaterialRequestDetailPage extends StatelessWidget {
  final MaterialRequest request;
  const MaterialRequestDetailPage({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text('Request #${request.id.length > 8 ? request.id.substring(0, 8) : request.id}'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Status ──
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(color: AppColors.cardShadow, blurRadius: 6, offset: Offset(0, 2)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Request Details',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.primaryText),
                    ),
                    StatusBadge(label: request.status.name, color: AppColors.warning),
                  ],
                ),
                const Divider(height: 24),
                InfoRow(label: 'Job ID', value: request.jobId),
                const SizedBox(height: 8),
                InfoRow(label: 'Artisan ID', value: request.artisanId),
                if (request.createdAt != null) ...[
                  const SizedBox(height: 8),
                  InfoRow(label: 'Requested', value: _formatDate(request.createdAt!)),
                ],
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ── Items ──
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(color: AppColors.cardShadow, blurRadius: 6, offset: Offset(0, 2)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Requested Items',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.primaryText),
                ),
                const SizedBox(height: 12),
                if (request.items.isEmpty)
                  const Text('No items listed.', style: TextStyle(color: AppColors.secondaryText))
                else
                  ...request.items.map((item) => _ItemTile(item: item)),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ── CTA ──
          if (request.status == MaterialRequestStatus.pending)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.supplierQuoteCreate,
                    arguments: request,
                  );
                },
                icon: const Icon(Icons.request_quote_outlined),
                label: const Text('Submit Quote'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}

class _ItemTile extends StatelessWidget {
  final MaterialRequestItem item;
  const _ItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.inventory_2_outlined, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.primaryText),
                ),
                const SizedBox(height: 2),
                Text(
                  'Qty: ${item.quantity}${item.unit != null ? ' ${item.unit}' : ''}',
                  style: const TextStyle(fontSize: 13, color: AppColors.secondaryText),
                ),
                if (item.specifications != null && item.specifications!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    item.specifications!,
                    style: const TextStyle(fontSize: 12, color: AppColors.tertiaryText),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
