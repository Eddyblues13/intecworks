import 'package:flutter/material.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/enums/enums.dart';

/// Chip badge showing current job status.
class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const StatusBadge({super.key, required this.label, required this.color});

  /// Convenience factory for job statuses.
  factory StatusBadge.fromJobStatus(JobStatus status) {
    return StatusBadge(
      label: _jobStatusLabel(status),
      color: _jobStatusColor(status),
    );
  }

  /// Convenience factory for escrow statuses.
  factory StatusBadge.fromEscrowStatus(EscrowStatus status) {
    return StatusBadge(label: status.name, color: _escrowStatusColor(status));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  static String _jobStatusLabel(JobStatus s) {
    // Convert enum name to readable label
    return s.name
        .replaceAllMapped(RegExp(r'([A-Z])'), (m) => ' ${m.group(1)}')
        .trim()
        .replaceFirst(s.name[0], s.name[0].toUpperCase());
  }

  static Color _jobStatusColor(JobStatus s) {
    switch (s) {
      case JobStatus.created:
      case JobStatus.open:
      case JobStatus.pending:
      case JobStatus.matched:
        return AppColors.info;
      case JobStatus.workInProgress:
        return AppColors.primary;
      case JobStatus.completed:
      case JobStatus.completionApproved:
        return AppColors.success;
      case JobStatus.cancelled:
        return AppColors.error;
      case JobStatus.disputed:
        return AppColors.warning;
      default:
        return AppColors.secondaryText;
    }
  }

  static Color _escrowStatusColor(EscrowStatus s) {
    switch (s) {
      case EscrowStatus.fullyFunded:
      case EscrowStatus.heldInEscrow:
        return AppColors.escrowHeld;
      case EscrowStatus.released:
        return AppColors.escrowReleased;
      case EscrowStatus.refunded:
        return AppColors.escrowRefunded;
      case EscrowStatus.disputed:
        return AppColors.escrowDisputed;
      default:
        return AppColors.secondaryText;
    }
  }
}
