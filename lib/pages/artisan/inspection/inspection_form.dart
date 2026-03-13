import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/services/cloudinary_service.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/app_button.dart';
import 'package:intecworks/common/widgets/app_text_field.dart';
import 'bloc/inspection_bloc.dart';
import 'bloc/inspection_event.dart';
import 'bloc/inspection_state.dart';

class InspectionFormPage extends StatefulWidget {
  final Job job;
  const InspectionFormPage({super.key, required this.job});

  @override
  State<InspectionFormPage> createState() => _InspectionFormPageState();
}

class _InspectionFormPageState extends State<InspectionFormPage> {
  final _findingsController = TextEditingController();
  final _picker = ImagePicker();
  bool _uploading = false;

  @override
  void dispose() {
    _findingsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InspectionBloc, InspectionState>(
      listener: (context, state) {
        if (state.status == InspectionStatus.submitted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Inspection submitted successfully')),
          );
          Navigator.pushReplacementNamed(
            context,
            AppRoutes.scopeClassification,
            arguments: widget.job,
          );
        }
        if (state.status == InspectionStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Submission failed')),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          appBar: AppBar(
            title: const Text('Inspection Report'),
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

                // ── Findings ──
                const Text(
                  'Findings *',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                AppTextField(
                  controller: _findingsController,
                  labelText: 'Findings',
                  hintText: 'Describe what you found during inspection…',
                  maxLines: 5,
                  onChanged: (v) => context.read<InspectionBloc>().add(
                    InspectionFindingsChanged(v),
                  ),
                ),
                const SizedBox(height: 20),

                // ── Estimated days ──
                const Text(
                  'Estimated Days *',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    IconButton(
                      onPressed: state.estimatedDays > 1
                          ? () => context.read<InspectionBloc>().add(
                              InspectionEstimatedDaysChanged(
                                state.estimatedDays - 1,
                              ),
                            )
                          : null,
                      icon: const Icon(Icons.remove_circle_outline),
                      color: AppColors.primary,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Text(
                        '${state.estimatedDays}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => context.read<InspectionBloc>().add(
                        InspectionEstimatedDaysChanged(state.estimatedDays + 1),
                      ),
                      icon: const Icon(Icons.add_circle_outline),
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      state.estimatedDays == 1 ? 'day' : 'days',
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // ── Photos ──
                const Text(
                  'Inspection Photos',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ...state.images.asMap().entries.map(
                      (entry) => Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              entry.value,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: () => context.read<InspectionBloc>().add(
                                InspectionImageRemoved(entry.key),
                              ),
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: _uploading ? null : _pickImage,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.divider),
                        ),
                        child: _uploading
                            ? const Center(
                                child: SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              )
                            : const Icon(
                                Icons.add_a_photo,
                                color: AppColors.tertiaryText,
                              ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                // ── Submit ──
                AppButton(
                  text: 'Submit Inspection',
                  isLoading: state.status == InspectionStatus.submitting,
                  onPressed: state.isValid
                      ? () => context.read<InspectionBloc>().add(
                          InspectionSubmitted(widget.job.id),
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

  Future<void> _pickImage() async {
    final file = await _picker.pickImage(source: ImageSource.camera);
    if (file == null) return;

    setState(() => _uploading = true);
    try {
      final result = await CloudinaryService.upload(
        filePath: file.path,
        folder: 'intecworks/inspection',
      );
      if (mounted) {
        context.read<InspectionBloc>().add(
          InspectionImageAdded(result.secureUrl),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Upload failed: $e')));
      }
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }
}
