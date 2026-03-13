import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/services/cloudinary_service.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/widgets.dart';
import 'bloc/post_job_bloc.dart';
import 'bloc/post_job_event.dart';
import 'bloc/post_job_state.dart';

class PostJobPage extends StatefulWidget {
  const PostJobPage({super.key});

  @override
  State<PostJobPage> createState() => _PostJobPageState();
}

class _PostJobPageState extends State<PostJobPage> {
  final _descController = TextEditingController();
  final _locationController = TextEditingController();
  final _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    context.read<PostJobBloc>().add(const PostJobCategoriesLoaded());
  }

  @override
  void dispose() {
    _descController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final file = await _picker.pickImage(source: ImageSource.gallery);
    if (file == null || !mounted) return;
    try {
      final result = await CloudinaryService.upload(
        filePath: file.path,
        folder: 'jobs',
      );
      if (mounted) {
        context.read<PostJobBloc>().add(PostJobImageAdded(result.secureUrl));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Upload failed: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Post a Job'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: BlocConsumer<PostJobBloc, PostJobState>(
        listener: (context, state) {
          if (state.status == PostJobStatus.submitted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Job posted successfully!'),
                backgroundColor: AppColors.success,
              ),
            );
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.clientHome,
              (route) => false,
            );
          }
          if (state.status == PostJobStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? 'Something went wrong'),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Category dropdown ──
                const Text(
                  'Category',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      hint: const Text('Select a category'),
                      value: state.categoryId,
                      items: state.categories
                          .map(
                            (c) => DropdownMenuItem(
                              value: c.id,
                              child: Text(c.name),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          context.read<PostJobBloc>().add(
                            PostJobCategorySelected(val),
                          );
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Subcategory dropdown ──
                if (state.subcategories.isNotEmpty) ...[
                  const Text(
                    'Subcategory',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        hint: const Text('Select a subcategory (optional)'),
                        value: state.subcategoryId,
                        items: state.subcategories
                            .map(
                              (s) => DropdownMenuItem(
                                value: s.id,
                                child: Text(s.name),
                              ),
                            )
                            .toList(),
                        onChanged: (val) {
                          if (val != null) {
                            context.read<PostJobBloc>().add(
                              PostJobFieldUpdated(
                                field: 'subcategoryId',
                                value: val,
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // ── Job Type ──
                const Text(
                  'Job Type',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _JobTypeChip(
                        label: 'Custom',
                        isSelected: state.jobType == 'custom',
                        onTap: () => context.read<PostJobBloc>().add(
                          const PostJobFieldUpdated(
                            field: 'jobType',
                            value: 'custom',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _JobTypeChip(
                        label: 'Fixed Price',
                        isSelected: state.jobType == 'fixedPrice',
                        onTap: () => context.read<PostJobBloc>().add(
                          const PostJobFieldUpdated(
                            field: 'jobType',
                            value: 'fixedPrice',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // ── Description ──
                AppTextField(
                  labelText: 'Description',
                  hintText: 'Describe the work needed...',
                  maxLines: 4,
                  controller: _descController,
                  onChanged: (val) => context.read<PostJobBloc>().add(
                    PostJobFieldUpdated(field: 'description', value: val),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Location ──
                AppTextField(
                  labelText: 'Location',
                  hintText: 'e.g. 123 Main St, Sandton',
                  controller: _locationController,
                  onChanged: (val) => context.read<PostJobBloc>().add(
                    PostJobFieldUpdated(field: 'location', value: val),
                  ),
                ),
                const SizedBox(height: 20),

                // ── Images ──
                const Text(
                  'Photos',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ...state.imageUrls.asMap().entries.map((entry) {
                      return Stack(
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
                            top: 2,
                            right: 2,
                            child: GestureDetector(
                              onTap: () => context.read<PostJobBloc>().add(
                                PostJobImageRemoved(entry.key),
                              ),
                              child: Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  color: AppColors.error,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 14,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.primary.withValues(alpha: 0.3),
                          ),
                        ),
                        child: const Icon(
                          Icons.add_a_photo_outlined,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),

                // ── Submit ──
                AppButton(
                  text: 'Post Job',
                  isLoading: state.status == PostJobStatus.submitting,
                  onPressed: state.canSubmit
                      ? () => context.read<PostJobBloc>().add(
                          const PostJobSubmitted(),
                        )
                      : null,
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ── Job Type Chip ──
class _JobTypeChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _JobTypeChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.divider,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : AppColors.primaryText,
            ),
          ),
        ),
      ),
    );
  }
}
