import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/widgets.dart';
import 'bloc/supplier_quote_bloc.dart';
import 'bloc/supplier_quote_event.dart';
import 'bloc/supplier_quote_state.dart';

class SupplierQuoteCreatePage extends StatefulWidget {
  final MaterialRequest request;
  const SupplierQuoteCreatePage({super.key, required this.request});

  @override
  State<SupplierQuoteCreatePage> createState() =>
      _SupplierQuoteCreatePageState();
}

class _SupplierQuoteCreatePageState extends State<SupplierQuoteCreatePage> {
  final _nameCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController();
  final _unitCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _deliveryFeeCtrl = TextEditingController();
  final _deliveryDaysCtrl = TextEditingController(text: '1');
  final _notesCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _qtyCtrl.dispose();
    _unitCtrl.dispose();
    _priceCtrl.dispose();
    _deliveryFeeCtrl.dispose();
    _deliveryDaysCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Create Quote'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: BlocConsumer<SupplierQuoteBloc, SupplierQuoteState>(
        listener: (context, state) {
          if (state.status == SupplierQuoteFormStatus.submitted) {
            Navigator.pushReplacementNamed(
              context,
              AppRoutes.supplierQuoteSubmitted,
            );
          }
          if (state.status == SupplierQuoteFormStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? 'Failed to submit quote'),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // ── Request Summary ──
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.info.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Quoting for:',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.secondaryText,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${widget.request.items.length} item(s) — Job #${widget.request.jobId}',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryText,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Add Line Items ──
                  const SectionHeader(title: 'Quote Items'),
                  const SizedBox(height: 8),
                  ...state.items.asMap().entries.map((e) => _QuoteItemRow(
                        index: e.key,
                        item: e.value,
                        onRemove: () {
                          context
                              .read<SupplierQuoteBloc>()
                              .add(SupplierQuoteItemRemoved(e.key));
                        },
                      )),
                  _AddItemForm(
                    nameCtrl: _nameCtrl,
                    qtyCtrl: _qtyCtrl,
                    unitCtrl: _unitCtrl,
                    priceCtrl: _priceCtrl,
                    onAdd: _addItem,
                  ),

                  const SizedBox(height: 20),

                  // ── Delivery ──
                  const SectionHeader(title: 'Delivery'),
                  const SizedBox(height: 8),
                  AppTextField(
                    label: 'Delivery Fee (R)',
                    controller: _deliveryFeeCtrl,
                    keyboardType: TextInputType.number,
                    onChanged: (val) {
                      final fee = double.tryParse(val) ?? 0.0;
                      context
                          .read<SupplierQuoteBloc>()
                          .add(SupplierQuoteDeliveryFeeChanged(fee));
                    },
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    label: 'Estimated Delivery (days)',
                    controller: _deliveryDaysCtrl,
                    keyboardType: TextInputType.number,
                    onChanged: (val) {
                      final days = int.tryParse(val) ?? 1;
                      context
                          .read<SupplierQuoteBloc>()
                          .add(SupplierQuoteDeliveryDaysChanged(days));
                    },
                  ),

                  const SizedBox(height: 20),

                  // ── Notes ──
                  AppTextField(
                    label: 'Notes (optional)',
                    controller: _notesCtrl,
                    maxLines: 3,
                    onChanged: (val) {
                      context
                          .read<SupplierQuoteBloc>()
                          .add(SupplierQuoteNotesChanged(val));
                    },
                  ),

                  const SizedBox(height: 20),

                  // ── Total ──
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
                      children: [
                        _SummaryRow(
                          label: 'Items Total',
                          value: 'R ${state.totalAmount.toStringAsFixed(2)}',
                        ),
                        const SizedBox(height: 4),
                        _SummaryRow(
                          label: 'Delivery Fee',
                          value: 'R ${state.deliveryFee.toStringAsFixed(2)}',
                        ),
                        const Divider(height: 16),
                        _SummaryRow(
                          label: 'Grand Total',
                          value: 'R ${state.grandTotal.toStringAsFixed(2)}',
                          bold: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ── Submit ──
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: state.items.isEmpty
                          ? null
                          : () {
                              context.read<SupplierQuoteBloc>().add(
                                    SupplierQuoteSubmitted(
                                      widget.request.id,
                                    ),
                                  );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Submit Quote',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
              if (state.status == SupplierQuoteFormStatus.submitting)
                const LoadingOverlay(),
            ],
          );
        },
      ),
    );
  }

  void _addItem() {
    final name = _nameCtrl.text.trim();
    final qty = int.tryParse(_qtyCtrl.text) ?? 1;
    final price = double.tryParse(_priceCtrl.text) ?? 0.0;
    if (name.isEmpty || price <= 0) return;

    context.read<SupplierQuoteBloc>().add(SupplierQuoteItemAdded(
          name: name,
          quantity: qty,
          unit: _unitCtrl.text.trim().isNotEmpty ? _unitCtrl.text.trim() : null,
          unitPrice: price,
        ));

    _nameCtrl.clear();
    _qtyCtrl.clear();
    _unitCtrl.clear();
    _priceCtrl.clear();
  }
}

class _AddItemForm extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController qtyCtrl;
  final TextEditingController unitCtrl;
  final TextEditingController priceCtrl;
  final VoidCallback onAdd;

  const _AddItemForm({
    required this.nameCtrl,
    required this.qtyCtrl,
    required this.unitCtrl,
    required this.priceCtrl,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Add Item',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          AppTextField(label: 'Item Name', controller: nameCtrl),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  label: 'Qty',
                  controller: qtyCtrl,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: AppTextField(label: 'Unit', controller: unitCtrl),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: AppTextField(
                  label: 'Unit Price (R)',
                  controller: priceCtrl,
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add'),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuoteItemRow extends StatelessWidget {
  final int index;
  final SupplierQuoteItem item;
  final VoidCallback onRemove;

  const _QuoteItemRow({
    required this.index,
    required this.item,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryText,
                  ),
                ),
                Text(
                  '${item.quantity}${item.unit != null ? ' ${item.unit}' : ''} × R ${item.unitPrice.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'R ${(item.unitPrice * item.quantity).toStringAsFixed(2)}',
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.primaryText,
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: onRemove,
            child: const Icon(Icons.close, size: 18, color: AppColors.error),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
            color: AppColors.primaryText,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: bold ? 16 : 14,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
            color: bold ? AppColors.primary : AppColors.primaryText,
          ),
        ),
      ],
    );
  }
}
