import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/app_button.dart';
import 'bloc/material_request_bloc.dart';
import 'bloc/material_request_event.dart';
import 'bloc/material_request_state.dart';

class MaterialRequestFormPage extends StatelessWidget {
  final Job job;
  const MaterialRequestFormPage({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MaterialRequestBloc, MaterialRequestFormState>(
      listener: (context, state) {
        if (state.status == MaterialRequestFormStatus.submitted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Material request submitted')),
          );
          Navigator.pushReplacementNamed(
            context,
            AppRoutes.materialRequestStatus,
            arguments: job,
          );
        }
        if (state.status == MaterialRequestFormStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Failed')),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          appBar: AppBar(
            title: const Text('Request Materials'),
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.whiteText,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Job reference ──
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Job: ${job.categoryId} — ${job.location}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Materials Needed',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => _showAddItemDialog(context),
                      icon: const Icon(Icons.add),
                      label: const Text('Add'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                Expanded(
                  child: state.items.isEmpty
                      ? const Center(
                          child: Text(
                            'No materials added yet.',
                            style: TextStyle(color: AppColors.secondaryText),
                          ),
                        )
                      : ListView.builder(
                          itemCount: state.items.length,
                          itemBuilder: (context, index) {
                            final item = state.items[index];
                            return Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                title: Text(item.name),
                                subtitle: Text(
                                  'Qty: ${item.quantity}${item.unit != null ? ' ${item.unit}' : ''}',
                                ),
                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: AppColors.error,
                                  ),
                                  onPressed: () => context
                                      .read<MaterialRequestBloc>()
                                      .add(MaterialItemRemoved(index)),
                                ),
                              ),
                            );
                          },
                        ),
                ),

                AppButton(
                  text: 'Submit Request',
                  isLoading:
                      state.status == MaterialRequestFormStatus.submitting,
                  onPressed: state.isValid
                      ? () => context.read<MaterialRequestBloc>().add(
                          MaterialRequestSubmitted(job.id),
                        )
                      : null,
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
    final nameC = TextEditingController();
    final qtyC = TextEditingController(text: '1');
    final unitC = TextEditingController();
    final specC = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Material'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameC,
                decoration: const InputDecoration(labelText: 'Material Name'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: qtyC,
                decoration: const InputDecoration(labelText: 'Quantity'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: unitC,
                decoration: const InputDecoration(
                  labelText: 'Unit (e.g. kg, pcs)',
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: specC,
                decoration: const InputDecoration(labelText: 'Specifications'),
                maxLines: 2,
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
              if (nameC.text.isEmpty) return;
              context.read<MaterialRequestBloc>().add(
                MaterialItemAdded(
                  MaterialRequestItem(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    requestId: '',
                    name: nameC.text,
                    quantity: int.tryParse(qtyC.text) ?? 1,
                    unit: unitC.text.isNotEmpty ? unitC.text : null,
                    specifications: specC.text.isNotEmpty ? specC.text : null,
                  ),
                ),
              );
              Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
