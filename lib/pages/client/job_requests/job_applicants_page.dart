import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/empty_state_widget.dart';
import 'bloc/job_applicants_bloc.dart';
import 'bloc/job_applicants_event.dart';
import 'bloc/job_applicants_state.dart';

class JobApplicantsPage extends StatefulWidget {
  final Job job;
  const JobApplicantsPage({super.key, required this.job});

  @override
  State<JobApplicantsPage> createState() => _JobApplicantsPageState();
}

class _JobApplicantsPageState extends State<JobApplicantsPage> {
  @override
  void initState() {
    super.initState();
    context.read<JobApplicantsBloc>().add(JobApplicantsLoaded(widget.job.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Job Applicants'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: BlocConsumer<JobApplicantsBloc, JobApplicantsState>(
        listener: (context, state) {
          if (state.status == JobApplicantsStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? 'Something went wrong'),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.status == JobApplicantsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.applicants.isEmpty) {
            return const Center(
              child: EmptyStateWidget(
                icon: Icons.person_search_outlined,
                title: 'No applicants yet',
                subtitle: 'Artisans who respond to your job will appear here.',
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.applicants.length,
            itemBuilder: (context, index) {
              final artisan = state.applicants[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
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
                  children: [
                    // ── Artisan info ──
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: AppColors.primary.withValues(
                            alpha: 0.1,
                          ),
                          backgroundImage: artisan.avatarUrl != null
                              ? NetworkImage(artisan.avatarUrl!)
                              : null,
                          child: artisan.avatarUrl == null
                              ? Text(
                                  artisan.fullName.isNotEmpty
                                      ? artisan.fullName[0].toUpperCase()
                                      : '?',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: AppColors.primary,
                                  ),
                                )
                              : null,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                artisan.fullName,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: AppColors.tierGold,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    artisan.rating.toStringAsFixed(1),
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${artisan.completedJobs} jobs done',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.tertiaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pushNamed(
                            context,
                            AppRoutes.artisanPublicProfile,
                            arguments: artisan,
                          ),
                          icon: const Icon(
                            Icons.info_outline,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // ── Accept / Reject ──
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed:
                                state.status == JobApplicantsStatus.acting
                                ? null
                                : () => context.read<JobApplicantsBloc>().add(
                                    JobApplicantRejected(
                                      jobId: widget.job.id,
                                      artisanId: artisan.id,
                                    ),
                                  ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.error,
                              side: const BorderSide(color: AppColors.error),
                            ),
                            child: const Text('Reject'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed:
                                state.status == JobApplicantsStatus.acting
                                ? null
                                : () => context.read<JobApplicantsBloc>().add(
                                    JobApplicantAccepted(
                                      jobId: widget.job.id,
                                      artisanId: artisan.id,
                                    ),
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
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
