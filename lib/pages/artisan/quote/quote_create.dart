import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/app_button.dart';
import 'package:intecworks/common/widgets/app_text_field.dart';
import 'bloc/quote_create_bloc.dart';
import 'bloc/quote_create_event.dart';
import 'bloc/quote_create_state.dart';

class QuoteCreatePage extends StatefulWidget {
  final Job job;
  const QuoteCreatePage({super.key, required this.job});

  @override
  State<QuoteCreatePage> createState() => _QuoteCreatePageState();
}

class _QuoteCreatePageState extends State<QuoteCreatePage> {
  final _timelineController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _timelineController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuoteCreateBloc, QuoteCreateState>(
      listener: (context, state) {
        if (state.status == QuoteCreateStatus.submitted) {
          Navigator.pushReplacementNamed(
            context,
            AppRoutes.quoteSubmitted,
            arguments: widget.job,
          );
        }
        if (state.status == QuoteCreateStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Submission failed')),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          appBar: AppBar(
            title: const Text('Create Quote'),
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.whiteText,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Job reference ──
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Job: ${widget.job.categoryId} — ${widget.job.location}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // ── Items list ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Quote Items',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => _showAddItemDialog(context),
                      icon: const Icon(Icons.add),
                      label: const Text('Add Item'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                if (state.items.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        'No items added yet. Tap "Add Item" above.',
                        style: TextStyle(color: AppColors.secondaryText),
                      ),
                    ),
                  )
                else
                  ...state.items.asMap().entries.map((entry) {
                    final item = entry.value;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: item.type == QuoteItemType.labor
                                  ? AppColors.primary.withValues(alpha: 0.1)
                                  : AppColors.warning.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              item.type == QuoteItemType.labor
                                  ? 'Labor'
                                  : 'Material',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: item.type == QuoteItemType.labor
                                    ? AppColors.primary
                                    : AppColors.warning,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.description,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  '${item.quantity} × R${item.unitPrice.toStringAsFixed(2)} = R${item.totalPrice.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => context
                                .read<QuoteCreateBloc>()
                                .add(QuoteItemRemoved(entry.key)),
                            icon: const Icon(
                              Icons.delete_outline,
                              color: AppColors.error,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                const SizedBox(height: 16),

                // ── Totals ──
                if (state.items.isNotEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        _TotalRow(label: 'Labor', amount: state.laborTotal),
                        _TotalRow(
                          label: 'Materials',
                          amount: state.materialTotal,
                        ),
                        const Divider(),
                        _TotalRow(
                          label: 'Total',
                          amount: state.totalAmount,
                          bold: true,
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 20),

                // ── Timeline ──
                AppTextField(
                  controller: _timelineController,
                  labelText: 'Timeline *',
                  hintText: 'e.g., 2 days, 1 week',
                  onChanged: (v) => context.read<QuoteCreateBloc>().add(
                    QuoteTimelineChanged(v),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Notes ──
                AppTextField(
                  controller: _notesController,
                  labelText: 'Notes',
                  hintText: 'Optional notes for the client…',
                  maxLines: 3,
                  onChanged: (v) =>
                      context.read<QuoteCreateBloc>().add(QuoteNotesChanged(v)),
                ),
                const SizedBox(height: 24),

                // ── Preview + Submit ──
                Row(
                  children: [
                    Expanded(
                      child: AppOutlineButton(
                        text: 'Preview',
                        onPressed: state.isValid
                            ? () => Navigator.pushNamed(
                                context,
                                AppRoutes.quotePreview,
                                arguments: state,
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: AppButton(
                        text: 'Submit Quote',
                        isLoading: state.status == QuoteCreateStatus.submitting,
                        onPressed: state.isValid
                            ? () => context.read<QuoteCreateBloc>().add(
                                QuoteCreateSubmitted(widget.job.id),
                              )
                            : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showAddItemDialog(BuildContext context) {
    final descC = TextEditingController();
    final qtyC = TextEditingController(text: '1');
    final priceC = TextEditingController();
    var type = QuoteItemType.labor;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Add Quote Item'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<QuoteItemType>(
                  segments: const [
                    ButtonSegment(
                      value: QuoteItemType.labor,
                      label: Text('Labor'),
                    ),
                    ButtonSegment(
                      value: QuoteItemType.material,
                      label: Text('Material'),
                    ),
                  ],
                  selected: {type},
                  onSelectionChanged: (s) =>
                      setDialogState(() => type = s.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descC,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: qtyC,
                  decoration: const InputDecoration(labelText: 'Quantity'),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: priceC,
                  decoration: const InputDecoration(
                    labelText: 'Unit Price (R)',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final qty = int.tryParse(qtyC.text) ?? 1;
                final price = double.tryParse(priceC.text) ?? 0;
                if (descC.text.isEmpty || price <= 0) return;

                context.read<QuoteCreateBloc>().add(
                  QuoteItemAdded(
                    QuoteItem(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      quoteId: '',
                      type: type,
                      description: descC.text,
                      quantity: qty,
                      unitPrice: price,
                      totalPrice: qty * price,
                    ),
                  ),
                );
                Navigator.pop(ctx);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  final String label;
  final double amount;
  final bool bold;

  const _TotalRow({
    required this.label,
    required this.amount,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: bold ? 16 : 14,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
              color: bold ? AppColors.primaryText : AppColors.secondaryText,
            ),
          ),
          Text(
            'R ${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: bold ? 16 : 14,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              color: bold ? AppColors.primary : AppColors.primaryText,
            ),
          ),
        ],
      ),
    );
  }
}
