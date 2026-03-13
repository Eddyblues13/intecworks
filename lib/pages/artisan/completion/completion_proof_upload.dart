import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/services/cloudinary_service.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/app_button.dart';
import 'package:intecworks/common/widgets/app_text_field.dart';
import 'bloc/completion_bloc.dart';
import 'bloc/completion_event.dart';
import 'bloc/completion_state.dart';

class CompletionProofUploadPage extends StatefulWidget {
  final Job job;
  const CompletionProofUploadPage({super.key, required this.job});

  @override
  State<CompletionProofUploadPage> createState() =>
      _CompletionProofUploadPageState();
}

class _CompletionProofUploadPageState extends State<CompletionProofUploadPage> {
  final _notesController = TextEditingController();
  final _picker = ImagePicker();
  bool _uploading = false;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CompletionBloc, CompletionState>(
      listener: (context, state) {
        if (state.status == CompletionStatus.submitted) {
          Navigator.pushReplacementNamed(
            context,
            AppRoutes.workCompleted,
            arguments: widget.job,
          );
        }
        if (state.status == CompletionStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Failed')),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          appBar: AppBar(
            title: const Text('Completion Proof'),
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.whiteText,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Before photos ──
                const Text(
                  'Before Photos *',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Photos taken before work started',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.secondaryText,
                  ),
                ),
                const SizedBox(height: 8),
                _buildImageGrid(
                  images: state.beforeImages,
                  onAdd: () => _pickAndUpload(isBefore: true),
                ),
                const SizedBox(height: 24),

                // ── After photos ──
                const Text(
                  'After Photos *',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Photos taken after work completed',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.secondaryText,
                  ),
                ),
                const SizedBox(height: 8),
                _buildImageGrid(
                  images: state.afterImages,
                  onAdd: () => _pickAndUpload(isBefore: false),
                ),
                const SizedBox(height: 24),

                // ── Notes ──
                AppTextField(
                  controller: _notesController,
                  labelText: 'Notes',
                  hintText: 'Optional completion notes...',
                  maxLines: 3,
                  onChanged: (v) => context.read<CompletionBloc>().add(
                    CompletionNotesChanged(v),
                  ),
                ),
                const SizedBox(height: 32),

                // ── Submit ──
                AppButton(
                  text: 'Submit Completion Proof',
                  isLoading: state.status == CompletionStatus.submitting,
                  onPressed: state.isValid
                      ? () => context.read<CompletionBloc>().add(
                          CompletionSubmitted(widget.job.id),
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

  Widget _buildImageGrid({
    required List<String> images,
    required VoidCallback onAdd,
  }) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ...images.map(
          (url) => ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              url,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 80,
                height: 80,
                color: AppColors.divider,
                child: const Icon(Icons.broken_image),
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: _uploading ? null : onAdd,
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
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : const Icon(Icons.add_a_photo, color: AppColors.tertiaryText),
          ),
        ),
      ],
    );
  }

  Future<void> _pickAndUpload({required bool isBefore}) async {
    final file = await _picker.pickImage(source: ImageSource.camera);
    if (file == null) return;

    setState(() => _uploading = true);
    try {
      final result = await CloudinaryService.upload(
        filePath: file.path,
        folder: 'intecworks/completion',
      );
      if (mounted) {
        if (isBefore) {
          context.read<CompletionBloc>().add(
            CompletionBeforeImageAdded(result.secureUrl),
          );
        } else {
          context.read<CompletionBloc>().add(
            CompletionAfterImageAdded(result.secureUrl),
          );
        }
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
