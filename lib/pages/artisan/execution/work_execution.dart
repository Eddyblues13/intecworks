import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/app_button.dart';
import 'package:intecworks/common/widgets/info_row.dart';
import 'bloc/work_execution_bloc.dart';
import 'bloc/work_execution_event.dart';
import 'bloc/work_execution_state.dart';

class WorkExecutionPage extends StatelessWidget {
  final Job job;
  const WorkExecutionPage({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WorkExecutionBloc, WorkExecutionState>(
      listener: (context, state) {
        if (state.status == WorkExecutionStatus.inProgress) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Work started!')));
        }
        if (state.status == WorkExecutionStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Error')),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          appBar: AppBar(
            title: const Text('Work Execution'),
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.whiteText,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Job info ──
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
                      Text(
                        job.categoryId,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      InfoRow(label: 'Location', value: job.location),
                      InfoRow(
                        label: 'Status',
                        value: state.status == WorkExecutionStatus.inProgress
                            ? 'In Progress'
                            : 'Ready to Start',
                        valueColor:
                            state.status == WorkExecutionStatus.inProgress
                            ? AppColors.success
                            : AppColors.warning,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // ── Actions ──
                if (state.status != WorkExecutionStatus.inProgress)
                  AppButton(
                    text: 'Start Work',
                    isLoading: state.status == WorkExecutionStatus.starting,
                    onPressed: () => context.read<WorkExecutionBloc>().add(
                      WorkStarted(job.id),
                    ),
                  ),

                if (state.status == WorkExecutionStatus.inProgress) ...[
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
                ],
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }
}
