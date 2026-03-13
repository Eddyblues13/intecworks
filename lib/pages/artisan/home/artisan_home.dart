import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/job_card.dart';
import 'package:intecworks/common/widgets/section_header.dart';
import 'package:intecworks/common/widgets/stat_card.dart';
import 'package:intecworks/common/widgets/trust_indicator.dart';
import 'package:intecworks/common/widgets/empty_state_widget.dart';
import 'package:intecworks/common/widgets/app_button.dart';
import 'package:intecworks/pages/auth/bloc/auth_bloc.dart';
import 'package:intecworks/pages/auth/bloc/auth_event.dart';
import 'bloc/artisan_home_bloc.dart';
import 'bloc/artisan_home_event.dart';
import 'bloc/artisan_home_state.dart';

class ArtisanHomePage extends StatefulWidget {
  const ArtisanHomePage({super.key});

  @override
  State<ArtisanHomePage> createState() => _ArtisanHomePageState();
}

class _ArtisanHomePageState extends State<ArtisanHomePage> {
  int _currentNavIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<ArtisanHomeBloc>().add(const ArtisanHomeLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Artisan Dashboard'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.notifications),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _confirmLogout(context),
          ),
        ],
      ),
      body: BlocBuilder<ArtisanHomeBloc, ArtisanHomeState>(
        builder: (context, state) {
          if (state.status == ArtisanHomeStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == ArtisanHomeStatus.error) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: AppColors.error,
                  ),
                  const SizedBox(height: 12),
                  Text(state.errorMessage ?? 'Something went wrong'),
                  const SizedBox(height: 16),
                  AppButton(
                    text: 'Retry',
                    width: 120,
                    onPressed: () => context.read<ArtisanHomeBloc>().add(
                      const ArtisanHomeRefreshed(),
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<ArtisanHomeBloc>().add(const ArtisanHomeRefreshed());
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // ── Stats summary ──
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.cardShadow,
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      StatCard(
                        label: 'Active',
                        value: '${state.activeJobs.length}',
                        color: AppColors.success,
                      ),
                      StatCard(
                        label: 'Pending',
                        value: '${state.pendingMatches.length}',
                        color: AppColors.warning,
                      ),
                      StatCard(
                        label: 'Slots Left',
                        value:
                            '${state.profile?.remainingSlots ?? (3 - state.activeJobs.length)}',
                        color: AppColors.info,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // ── Trust indicator ──
                if (state.profile != null)
                  GestureDetector(
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.trustScore),
                    child: TrustIndicator(
                      score: state.profile!.trustScore,
                      tier: state.profile!.tier,
                    ),
                  ),
                const SizedBox(height: 24),

                // ── Pending Matches ──
                SectionHeader(
                  title: 'New Job Matches',
                  actionLabel: state.pendingMatches.isNotEmpty
                      ? 'View All'
                      : null,
                  onAction: state.pendingMatches.isNotEmpty
                      ? () => Navigator.pushNamed(
                          context,
                          AppRoutes.incomingJobList,
                        )
                      : null,
                ),
                const SizedBox(height: 12),
                if (state.pendingMatches.isEmpty)
                  const EmptyStateWidget(
                    icon: Icons.work_off_outlined,
                    title: 'No new job matches',
                    subtitle: 'New matches will appear here when available.',
                  )
                else
                  ...state.pendingMatches
                      .take(3)
                      .map(
                        (job) => JobCard(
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
                                  onPressed: () =>
                                      context.read<ArtisanHomeBloc>().add(
                                        ArtisanJobMatchResponded(
                                          jobId: job.id,
                                          accepted: false,
                                        ),
                                      ),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppColors.error,
                                    side: const BorderSide(
                                      color: AppColors.error,
                                    ),
                                  ),
                                  child: const Text('Decline'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed:
                                      (state.profile?.canAcceptJob ?? true)
                                      ? () =>
                                            context.read<ArtisanHomeBloc>().add(
                                              ArtisanJobMatchResponded(
                                                jobId: job.id,
                                                accepted: true,
                                              ),
                                            )
                                      : null,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.success,
                                    foregroundColor: Colors.white,
                                  ),
                                  child: const Text('Accept'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                const SizedBox(height: 24),

                // ── Active Jobs ──
                SectionHeader(
                  title: 'Active Jobs',
                  actionLabel: state.activeJobs.isNotEmpty ? 'View All' : null,
                  onAction: state.activeJobs.isNotEmpty
                      ? () => Navigator.pushNamed(
                          context,
                          AppRoutes.activeJobList,
                        )
                      : null,
                ),
                const SizedBox(height: 12),
                if (state.activeJobs.isEmpty)
                  const EmptyStateWidget(
                    icon: Icons.construction_outlined,
                    title: 'No active jobs',
                    subtitle: 'Accept a match to start working.',
                  )
                else
                  ...state.activeJobs
                      .take(3)
                      .map(
                        (job) => JobCard(
                          job: job,
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.activeJobDetail,
                            arguments: job,
                          ),
                        ),
                      ),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentNavIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.tertiaryText,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.work_outline),
            label: 'Jobs',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  void _onNavTap(int index) {
    if (index == _currentNavIndex) return;
    setState(() => _currentNavIndex = index);
    switch (index) {
      case 0:
        // Already on home
        break;
      case 1:
        Navigator.pushNamed(context, AppRoutes.activeJobList);
        break;
      case 2:
        Navigator.pushNamed(context, AppRoutes.chatList);
        break;
      case 3:
        Navigator.pushNamed(context, AppRoutes.artisanProfile);
        break;
    }
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<AuthBloc>().add(const AuthLogoutRequested());
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.login,
                (route) => false,
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
