import 'package:flutter/material.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/enums/enums.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/info_row.dart';
import 'package:intecworks/common/widgets/status_badge.dart';
import 'package:intecworks/common/widgets/app_button.dart';

/// Detail screen for an active job — shows status, actions, and progression.
class ActiveJobDetailPage extends StatelessWidget {
  final Job job;

  const ActiveJobDetailPage({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Job Detail'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          job.categoryId,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      StatusBadge.fromJobStatus(job.status),
                    ],
                  ),
                  const SizedBox(height: 12),
                  InfoRow(
                    label: 'Type',
                    value: job.jobType.name == 'fixedPrice'
                        ? 'Fixed Price'
                        : 'Custom',
                  ),
                  InfoRow(label: 'Location', value: job.location),
                  if (job.scopeClassification != null)
                    InfoRow(
                      label: 'Scope',
                      value: _scopeLabel(job.scopeClassification!),
                    ),
                  InfoRow(label: 'Status', value: _statusLabel(job.status)),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ── Description ──
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Description',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    job.description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.secondaryText,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ── Images ──
            if (job.images.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Photos',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 100,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: job.images.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, i) => ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            job.images[i],
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 100,
                              height: 100,
                              color: AppColors.divider,
                              child: const Icon(Icons.broken_image),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 24),

            // ── Action buttons based on status ──
            ..._buildActions(context),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildActions(BuildContext context) {
    final actions = <Widget>[];

    switch (job.status) {
      case JobStatus.accepted:
      case JobStatus.inspectionScheduled:
        actions.add(
          AppButton(
            text: 'Start Inspection',
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.inspectionForm,
              arguments: job,
            ),
          ),
        );
        break;

      case JobStatus.inspected:
        actions.add(
          AppButton(
            text: 'Classify Scope',
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.scopeClassification,
              arguments: job,
            ),
          ),
        );
        break;

      case JobStatus.scopeClassified:
        actions.add(
          AppButton(
            text: 'Create Quote',
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.quoteCreate,
              arguments: job,
            ),
          ),
        );
        break;

      case JobStatus.quoteApproved:
      case JobStatus.escrowFunded:
        actions.add(
          AppButton(
            text: 'Start Work',
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.workExecution,
              arguments: job,
            ),
          ),
        );
        break;

      case JobStatus.workInProgress:
        actions.addAll([
          AppButton(
            text: 'Request Materials',
            backgroundColor: AppColors.info,
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.materialRequestForm,
              arguments: job,
            ),
          ),
          const SizedBox(height: 12),
          AppButton(
            text: 'Upload Completion Proof',
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.completionProofUpload,
              arguments: job,
            ),
          ),
        ]);
        break;

      case JobStatus.completionPending:
        actions.add(
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Waiting for client confirmation…',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: AppColors.warning,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
        break;

      case JobStatus.completed:
      case JobStatus.completionApproved:
        actions.add(
          AppButton(
            text: 'View Earnings',
            backgroundColor: AppColors.success,
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.earningsArtisan),
          ),
        );
        break;

      default:
        break;
    }

    return actions;
  }

  String _scopeLabel(ScopeClassification sc) {
    switch (sc) {
      case ScopeClassification.normal:
        return 'Normal (≤ 2 days)';
      case ScopeClassification.custom:
        return 'Custom (≤ 5 days)';
      case ScopeClassification.projectReferral:
        return 'Project Referral (> 5 days)';
    }
  }

  String _statusLabel(JobStatus s) {
    return s.name
        .replaceAllMapped(RegExp(r'([A-Z])'), (m) => ' ${m.group(1)}')
        .trim();
  }
}
