import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/job_card.dart';
import 'package:intecworks/common/widgets/empty_state_widget.dart';
import 'bloc/incoming_jobs_bloc.dart';
import 'bloc/incoming_jobs_event.dart';
import 'bloc/incoming_jobs_state.dart';

class IncomingJobListPage extends StatefulWidget {
  const IncomingJobListPage({super.key});

  @override
  State<IncomingJobListPage> createState() => _IncomingJobListPageState();
}

class _IncomingJobListPageState extends State<IncomingJobListPage> {
  @override
  void initState() {
    super.initState();
    context.read<IncomingJobsBloc>().add(const IncomingJobsLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Incoming Jobs'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: BlocBuilder<IncomingJobsBloc, IncomingJobsState>(
        builder: (context, state) {
          if (state.status == IncomingJobsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.jobs.isEmpty) {
            return const EmptyStateWidget(
              icon: Icons.work_off_outlined,
              title: 'No incoming jobs',
              subtitle: 'New job matches will appear here.',
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<IncomingJobsBloc>().add(
                const IncomingJobsRefreshed(),
              );
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.jobs.length,
              itemBuilder: (context, index) {
                final job = state.jobs[index];
                return JobCard(
                  job: job,
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.incomingJobDetail,
                    arguments: job,
                  ),
                  trailing: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => context.read<IncomingJobsBloc>().add(
                            IncomingJobResponded(
                              jobId: job.id,
                              accepted: false,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.error,
                            side: const BorderSide(color: AppColors.error),
                          ),
                          child: const Text('Decline'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => context.read<IncomingJobsBloc>().add(
                            IncomingJobResponded(jobId: job.id, accepted: true),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.success,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Accept'),
                        ),
                      ),
                    ],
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
