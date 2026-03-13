import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/widgets.dart';
import 'package:intecworks/global.dart';
import 'bloc/verification_bloc.dart';
import 'bloc/verification_event.dart';
import 'bloc/verification_state.dart';

class VerificationUploadPage extends StatefulWidget {
  const VerificationUploadPage({super.key});

  @override
  State<VerificationUploadPage> createState() => _VerificationUploadPageState();
}

class _VerificationUploadPageState extends State<VerificationUploadPage> {
  final _picker = ImagePicker();

  Future<String?> _pickImage() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt_outlined),
                title: const Text('Take a Photo'),
                onTap: () => Navigator.pop(ctx, ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Choose from Gallery'),
                onTap: () => Navigator.pop(ctx, ImageSource.gallery),
              ),
            ],
          ),
        ),
      ),
    );

    if (source == null) return null;

    final picked = await _picker.pickImage(
      source: source,
      maxWidth: 1920,
      maxHeight: 1920,
      imageQuality: 85,
    );
    return picked?.path;
  }

  Future<void> _logout(BuildContext context) async {
    await Global.storageService.clearSession();
    if (context.mounted) {
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
    }
  }

  void _showExitConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Leave Verification?'),
        content: const Text(
          'You can come back to complete verification later. '
          'Would you like to log out?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Stay'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _logout(context);
            },
            child: Text('Logout', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<VerificationBloc, VerificationState>(
      listener: (context, state) {
        if (state.formStatus == VerificationFormStatus.success) {
          Navigator.of(
            context,
          ).pushReplacementNamed(AppRoutes.verificationPending);
        } else if (state.formStatus == VerificationFormStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? 'Submission failed'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: AppBar(
          title: const Text('Verification'),
          backgroundColor: AppColors.primaryBackground,
          foregroundColor: AppColors.primaryText,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => _showExitConfirmation(context),
          ),
          actions: [
            TextButton.icon(
              onPressed: () => _logout(context),
              icon: Icon(Icons.logout, size: 18.sp, color: AppColors.error),
              label: Text(
                'Logout',
                style: TextStyle(color: AppColors.error, fontSize: 13.sp),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 8.h),

                // ── Progress indicator ──
                _StepIndicator(currentStep: 0),
                SizedBox(height: 24.h),

                Text(
                  'Upload Your Documents',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryText,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'We need to verify your identity before you can start receiving jobs or orders.',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.secondaryText,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 28.h),

                // ── Upload tiles ──
                BlocBuilder<VerificationBloc, VerificationState>(
                  builder: (context, state) {
                    return Column(
                      children: [
                        _UploadTile(
                          label: 'Government-issued ID',
                          subtitle: 'NIN Slip, Passport, or Driver\'s License',
                          icon: Icons.badge_outlined,
                          isUploaded: state.idDocumentPath != null,
                          fileName: state.idDocumentPath,
                          onTap: () async {
                            final path = await _pickImage();
                            if (path != null && context.mounted) {
                              context.read<VerificationBloc>().add(
                                VerificationDocumentsUploaded(
                                  idDocumentPath: path,
                                ),
                              );
                            }
                          },
                        ),
                        SizedBox(height: 12.h),
                        _UploadTile(
                          label: 'Professional Certificate',
                          subtitle: 'Trade certificate or licence (optional)',
                          icon: Icons.workspace_premium_outlined,
                          isUploaded: state.certificationPath != null,
                          isOptional: true,
                          fileName: state.certificationPath,
                          onTap: () async {
                            final path = await _pickImage();
                            if (path != null && context.mounted) {
                              context.read<VerificationBloc>().add(
                                VerificationDocumentsUploaded(
                                  idDocumentPath: '',
                                  certificationPath: path,
                                ),
                              );
                            }
                          },
                        ),
                        SizedBox(height: 12.h),
                        _UploadTile(
                          label: 'Portfolio / Sample Work',
                          subtitle: 'Photos of previous work (optional)',
                          icon: Icons.image_outlined,
                          isUploaded: state.portfolioImagePath != null,
                          isOptional: true,
                          fileName: state.portfolioImagePath,
                          onTap: () async {
                            final path = await _pickImage();
                            if (path != null && context.mounted) {
                              context.read<VerificationBloc>().add(
                                VerificationDocumentsUploaded(
                                  idDocumentPath: '',
                                  portfolioImagePath: path,
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    );
                  },
                ),

                const Spacer(),

                // ── Info callout ──
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: AppColors.info.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: AppColors.info.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 20.sp,
                        color: AppColors.info,
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Text(
                          'Review usually takes 24–48 hours. You\'ll be notified once approved.',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.info,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),

                // ── Submit button ──
                BlocBuilder<VerificationBloc, VerificationState>(
                  builder: (context, state) {
                    final canSubmit =
                        state.idDocumentPath != null &&
                        state.idDocumentPath!.isNotEmpty;
                    return AppButton(
                      text: 'Submit for Review',
                      isLoading:
                          state.formStatus == VerificationFormStatus.loading,
                      onPressed: canSubmit
                          ? () {
                              context.read<VerificationBloc>().add(
                                const VerificationSubmitted(),
                              );
                            }
                          : null,
                    );
                  },
                ),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Step indicator bar ──
class _StepIndicator extends StatelessWidget {
  final int currentStep;
  const _StepIndicator({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    final steps = ['Upload', 'Review', 'Approved'];
    return Row(
      children: List.generate(steps.length, (i) {
        final isActive = i <= currentStep;
        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  if (i > 0)
                    Expanded(
                      child: Container(
                        height: 2.h,
                        color: isActive ? AppColors.primary : AppColors.divider,
                      ),
                    ),
                  Container(
                    width: 24.w,
                    height: 24.w,
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppColors.primary
                          : AppColors.secondaryBackground,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isActive ? AppColors.primary : AppColors.divider,
                      ),
                    ),
                    child: Center(
                      child: i < currentStep
                          ? Icon(Icons.check, size: 14.sp, color: Colors.white)
                          : Text(
                              '${i + 1}',
                              style: TextStyle(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                                color: isActive
                                    ? Colors.white
                                    : AppColors.tertiaryText,
                              ),
                            ),
                    ),
                  ),
                  if (i < steps.length - 1)
                    Expanded(
                      child: Container(
                        height: 2.h,
                        color: i < currentStep
                            ? AppColors.primary
                            : AppColors.divider,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 4.h),
              Text(
                steps[i],
                style: TextStyle(
                  fontSize: 10.sp,
                  color: isActive ? AppColors.primary : AppColors.tertiaryText,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

// ── Upload tile ──
class _UploadTile extends StatelessWidget {
  final String label;
  final String subtitle;
  final IconData icon;
  final bool isUploaded;
  final bool isOptional;
  final String? fileName;
  final VoidCallback onTap;

  const _UploadTile({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.isUploaded,
    this.isOptional = false,
    this.fileName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: isUploaded
                ? AppColors.success.withValues(alpha: 0.04)
                : AppColors.primaryBackground,
            border: Border.all(
              color: isUploaded ? AppColors.success : AppColors.divider,
            ),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: (isUploaded ? AppColors.success : AppColors.primary)
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  isUploaded ? Icons.check_circle : icon,
                  color: isUploaded ? AppColors.success : AppColors.primary,
                  size: 22.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            label,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryText,
                            ),
                          ),
                        ),
                        if (isOptional) ...[
                          SizedBox(width: 6.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 6.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.secondaryBackground,
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Text(
                              'Optional',
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: AppColors.tertiaryText,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      isUploaded
                          ? (fileName?.split('/').last ??
                                'Uploaded — tap to replace')
                          : subtitle,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: isUploaded
                            ? AppColors.success
                            : AppColors.secondaryText,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(
                isUploaded
                    ? Icons.swap_horiz_rounded
                    : Icons.cloud_upload_outlined,
                color: AppColors.tertiaryText,
                size: 22.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
