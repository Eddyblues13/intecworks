import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/empty_state_widget.dart';
import 'package:intecworks/common/widgets/job_card.dart';
import 'bloc/completed_jobs_bloc.dart';
import 'bloc/completed_jobs_event.dart';
import 'bloc/completed_jobs_state.dart';

class CompletedJobsPage extends StatefulWidget {
  const CompletedJobsPage({super.key});

  @override
  State<CompletedJobsPage> createState() => _CompletedJobsPageState();
}

class _CompletedJobsPageState extends State<CompletedJobsPage> {
  @override
  void initState() {
    super.initState();
    context.read<CompletedJobsBloc>().add(CompletedJobsLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Completed Jobs'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: BlocBuilder<CompletedJobsBloc, CompletedJobsState>(
        builder: (context, state) {
          if (state.status == CompletedJobsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == CompletedJobsStatus.error) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.errorMessage ?? 'Something went wrong'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context.read<CompletedJobsBloc>().add(
                      CompletedJobsRefreshed(),
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state.jobs.isEmpty) {
            return const Center(
              child: EmptyStateWidget(
                icon: Icons.check_circle_outline,
                title: 'No completed jobs',
                subtitle: 'Finished jobs will appear here.',
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<CompletedJobsBloc>().add(CompletedJobsRefreshed());
            },
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.jobs.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final job = state.jobs[index];
                return JobCard(
                  job: job,
                  trailing: TextButton.icon(
                    icon: const Icon(Icons.star_border, size: 18),
                    label: const Text('Review'),
                    onPressed: () => Navigator.pushNamed(
                      context,
                      AppRoutes.reviewArtisan,
                      arguments: job,
                    ),
                  ),
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.clientJobDetail,
                    arguments: job,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
