import 'package:flutter/material.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/widgets.dart';

/// When scope = projectReferral, artisan fills this form to explain
/// why the job should be escalated to a project-level engagement.
class ProjectReferralFormPage extends StatefulWidget {
  final int jobId;

  const ProjectReferralFormPage({super.key, required this.jobId});

  @override
  State<ProjectReferralFormPage> createState() =>
      _ProjectReferralFormPageState();
}

class _ProjectReferralFormPageState extends State<ProjectReferralFormPage> {
  final _reasonController = TextEditingController();
  final _notesController = TextEditingController();
  bool _submitting = false;

  Future<void> _submit() async {
    if (_reasonController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please provide a reason for referral.')),
      );
      return;
    }

    setState(() => _submitting = true);
    try {
      await ArtisanAPI.submitScopeClassification(
        jobId: widget.jobId.toString(),
        data: {
          'classification': 'projectReferral',
          'reason': _reasonController.text.trim(),
          if (_notesController.text.trim().isNotEmpty)
            'notes': _notesController.text.trim(),
        },
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Referral submitted. Admin will review shortly.'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.artisanHome,
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: AppColors.error),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  void dispose() {
    _reasonController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Project Referral'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.info.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.info.withValues(alpha: 0.3),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Project-Level Referral',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.info,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'This job requires more than 5 days and needs to be managed '
                    'as a project. Please explain why and provide any relevant details.',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            AppTextField(
              labelText: 'Reason for Referral',
              hintText:
                  'Explain why this job needs project-level management...',
              maxLines: 4,
              controller: _reasonController,
            ),
            const SizedBox(height: 16),

            AppTextField(
              labelText: 'Additional Notes (Optional)',
              hintText: 'Recommended contractors, estimated budget, etc.',
              maxLines: 3,
              controller: _notesController,
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitting ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _submitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Submit Referral',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
