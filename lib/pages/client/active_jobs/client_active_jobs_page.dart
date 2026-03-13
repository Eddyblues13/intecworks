import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/empty_state_widget.dart';
import 'package:intecworks/common/widgets/job_card.dart';
import 'bloc/client_active_jobs_bloc.dart';
import 'bloc/client_active_jobs_event.dart';
import 'bloc/client_active_jobs_state.dart';

class ClientActiveJobsPage extends StatefulWidget {
  const ClientActiveJobsPage({super.key});

  @override
  State<ClientActiveJobsPage> createState() => _ClientActiveJobsPageState();
}

class _ClientActiveJobsPageState extends State<ClientActiveJobsPage> {
  @override
  void initState() {
    super.initState();
    context.read<ClientActiveJobsBloc>().add(ClientActiveJobsLoaded());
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
      body: BlocBuilder<ClientActiveJobsBloc, ClientActiveJobsState>(
        builder: (context, state) {
          if (state.status == ClientActiveJobsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == ClientActiveJobsStatus.error) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.errorMessage ?? 'Something went wrong'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context.read<ClientActiveJobsBloc>().add(
                      ClientActiveJobsRefreshed(),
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
                icon: Icons.work_outline,
                title: 'No active jobs',
                subtitle: 'Jobs in progress will appear here.',
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<ClientActiveJobsBloc>().add(
                ClientActiveJobsRefreshed(),
              );
            },
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.jobs.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final job = state.jobs[index];
                return JobCard(
                  job: job,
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
