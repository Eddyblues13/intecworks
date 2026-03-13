import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/job_card.dart';
import 'package:intecworks/common/widgets/section_header.dart';
import 'package:intecworks/common/widgets/stat_card.dart';
import 'package:intecworks/common/widgets/empty_state_widget.dart';
import 'package:intecworks/common/widgets/app_button.dart';
import 'package:intecworks/pages/auth/bloc/auth_bloc.dart';
import 'package:intecworks/pages/auth/bloc/auth_event.dart';
import 'bloc/client_home_bloc.dart';
import 'bloc/client_home_event.dart';
import 'bloc/client_home_state.dart';

class ClientHomePage extends StatefulWidget {
  const ClientHomePage({super.key});

  @override
  State<ClientHomePage> createState() => _ClientHomePageState();
}

class _ClientHomePageState extends State<ClientHomePage> {
  int _currentNavIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<ClientHomeBloc>().add(const ClientHomeLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('IntecWorks'),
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
      body: BlocBuilder<ClientHomeBloc, ClientHomeState>(
        builder: (context, state) {
          if (state.status == ClientHomeStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == ClientHomeStatus.error) {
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
                    onPressed: () => context.read<ClientHomeBloc>().add(
                      const ClientHomeRefreshed(),
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<ClientHomeBloc>().add(const ClientHomeRefreshed());
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // ── Search bar ──
                GestureDetector(
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.browseArtisans),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.cardShadow,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.search, color: AppColors.tertiaryText),
                        SizedBox(width: 12),
                        Text(
                          'What service do you need?',
                          style: TextStyle(
                            color: AppColors.tertiaryText,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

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
                        value: '${state.activeJobCount}',
                        color: AppColors.success,
                      ),
                      StatCard(
                        label: 'Pending',
                        value: '${state.pendingJobCount}',
                        color: AppColors.warning,
                      ),
                      StatCard(
                        label: 'Completed',
                        value: '${state.completedJobCount}',
                        color: AppColors.info,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // ── Post a Job CTA ──
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.postJob),
                    icon: const Icon(Icons.add_circle_outline),
                    label: const Text(
                      'Post a New Job',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // ── Service Categories ──
                SectionHeader(
                  title: 'Service Categories',
                  actionLabel: state.categories.isNotEmpty ? 'View All' : null,
                  onAction: state.categories.isNotEmpty
                      ? () => Navigator.pushNamed(
                          context,
                          AppRoutes.browseArtisans,
                        )
                      : null,
                ),
                const SizedBox(height: 12),
                if (state.categories.isEmpty)
                  const EmptyStateWidget(
                    icon: Icons.category_outlined,
                    title: 'No categories yet',
                    subtitle: 'Categories will appear here.',
                  )
                else
                  SizedBox(
                    height: 110,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final cat = state.categories[index];
                        return _CategoryChip(
                          name: cat.name,
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.browseArtisans,
                            arguments: cat.id,
                          ),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 24),

                // ── Recommended Artisans ──
                SectionHeader(
                  title: 'Recommended Artisans',
                  actionLabel: state.recommendedArtisans.isNotEmpty
                      ? 'View All'
                      : null,
                  onAction: state.recommendedArtisans.isNotEmpty
                      ? () => Navigator.pushNamed(
                          context,
                          AppRoutes.browseArtisans,
                        )
                      : null,
                ),
                const SizedBox(height: 12),
                if (state.recommendedArtisans.isEmpty)
                  const EmptyStateWidget(
                    icon: Icons.people_outline,
                    title: 'No recommendations yet',
                    subtitle: 'Hire artisans to get personalised picks.',
                  )
                else
                  SizedBox(
                    height: 170,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.recommendedArtisans.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final artisan = state.recommendedArtisans[index];
                        return _ArtisanCard(
                          artisan: artisan,
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.artisanPublicProfile,
                            arguments: artisan,
                          ),
                        );
                      },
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
                          AppRoutes.clientActiveJobs,
                        )
                      : null,
                ),
                const SizedBox(height: 12),
                if (state.activeJobs.isEmpty)
                  const EmptyStateWidget(
                    icon: Icons.work_off_outlined,
                    title: 'No active jobs',
                    subtitle: 'Post a job to get started with artisans.',
                  )
                else
                  ...state.activeJobs
                      .take(3)
                      .map(
                        (job) => JobCard(
                          job: job,
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.clientJobDetail,
                            arguments: job,
                          ),
                        ),
                      ),
                const SizedBox(height: 24),

                // ── Recently Hired ──
                if (state.recentlyHired.isNotEmpty) ...[
                  SectionHeader(
                    title: 'Recently Hired',
                    actionLabel: 'View All',
                    onAction: () => Navigator.pushNamed(
                      context,
                      AppRoutes.clientCompletedJobs,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 170,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.recentlyHired.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final artisan = state.recentlyHired[index];
                        return _ArtisanCard(
                          artisan: artisan,
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.artisanPublicProfile,
                            arguments: artisan,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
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
        break;
      case 1:
        Navigator.pushNamed(context, AppRoutes.clientActiveJobs);
        break;
      case 2:
        Navigator.pushNamed(context, AppRoutes.chatList);
        break;
      case 3:
        Navigator.pushNamed(context, AppRoutes.clientProfile);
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

// ── Category Chip ──
class _CategoryChip extends StatelessWidget {
  final String name;
  final VoidCallback onTap;
  const _CategoryChip({required this.name, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.build,
                color: AppColors.primary,
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Artisan Card (horizontal scroll) ──
class _ArtisanCard extends StatelessWidget {
  final PublicArtisan artisan;
  final VoidCallback onTap;
  const _ArtisanCard({required this.artisan, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.primary.withValues(alpha: 0.1),
              backgroundImage: artisan.avatarUrl != null
                  ? NetworkImage(artisan.avatarUrl!)
                  : null,
              child: artisan.avatarUrl == null
                  ? Text(
                      artisan.fullName.isNotEmpty
                          ? artisan.fullName[0].toUpperCase()
                          : '?',
                      style: const TextStyle(
                        fontSize: 22,
                        color: AppColors.primary,
                      ),
                    )
                  : null,
            ),
            const SizedBox(height: 8),
            Text(
              artisan.fullName,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star, color: AppColors.tierGold, size: 16),
                const SizedBox(width: 2),
                Text(
                  artisan.rating.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              '${artisan.completedJobs} jobs done',
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.tertiaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
