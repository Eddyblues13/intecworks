import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/job_card.dart';
import 'package:intecworks/common/widgets/empty_state_widget.dart';
import 'bloc/active_jobs_bloc.dart';
import 'bloc/active_jobs_event.dart';
import 'bloc/active_jobs_state.dart';

class ActiveJobListPage extends StatefulWidget {
  const ActiveJobListPage({super.key});

  @override
  State<ActiveJobListPage> createState() => _ActiveJobListPageState();
}

class _ActiveJobListPageState extends State<ActiveJobListPage> {
  @override
  void initState() {
    super.initState();
    context.read<ActiveJobsBloc>().add(const ActiveJobsLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Active Jobs'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: BlocBuilder<ActiveJobsBloc, ActiveJobsState>(
        builder: (context, state) {
          if (state.status == ActiveJobsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.jobs.isEmpty) {
            return const EmptyStateWidget(
              icon: Icons.construction_outlined,
              title: 'No active jobs',
              subtitle: 'Accept a job match to get started.',
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<ActiveJobsBloc>().add(const ActiveJobsRefreshed());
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
                    AppRoutes.activeJobDetail,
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
