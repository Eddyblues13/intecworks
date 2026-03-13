import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/empty_state_widget.dart';
import 'package:intecworks/common/widgets/job_card.dart';
import 'bloc/client_job_list_bloc.dart';
import 'bloc/client_job_list_event.dart';
import 'bloc/client_job_list_state.dart';

class ClientJobListPage extends StatefulWidget {
  const ClientJobListPage({super.key});

  @override
  State<ClientJobListPage> createState() => _ClientJobListPageState();
}

class _ClientJobListPageState extends State<ClientJobListPage> {
  @override
  void initState() {
    super.initState();
    context.read<ClientJobListBloc>().add(ClientJobListLoaded());
  }

  static const _filters = [
    null, // All
    'pending',
    'active',
    'completed',
    'cancelled',
  ];
  static const _filterLabels = [
    'All',
    'Pending',
    'Active',
    'Completed',
    'Cancelled',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('My Jobs'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.postJob),
          ),
        ],
      ),
      body: BlocBuilder<ClientJobListBloc, ClientJobListState>(
        builder: (context, state) {
          return Column(
            children: [
              // ── Filter chips ──
              SizedBox(
                height: 52,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  itemCount: _filters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, i) {
                    final selected = state.activeFilter == _filters[i];
                    return ChoiceChip(
                      label: Text(_filterLabels[i]),
                      selected: selected,
                      selectedColor: AppColors.primary,
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : AppColors.primaryText,
                        fontSize: 13,
                      ),
                      onSelected: (_) => context.read<ClientJobListBloc>().add(
                        ClientJobListFilterChanged(_filters[i]),
                      ),
                    );
                  },
                ),
              ),

              // ── List ──
              Expanded(
                child: state.status == ClientJobListStatus.loading
                    ? const Center(child: CircularProgressIndicator())
                    : state.status == ClientJobListStatus.error
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(state.errorMessage ?? 'Error'),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () => context
                                  .read<ClientJobListBloc>()
                                  .add(ClientJobListRefreshed()),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : state.jobs.isEmpty
                    ? const Center(
                        child: EmptyStateWidget(
                          icon: Icons.work_off_outlined,
                          title: 'No jobs found',
                          subtitle: 'Post a job to get started.',
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: () async {
                          context.read<ClientJobListBloc>().add(
                            ClientJobListRefreshed(),
                          );
                        },
                        child: ListView.separated(
                          padding: const EdgeInsets.all(16),
                          itemCount: state.jobs.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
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
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
