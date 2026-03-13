import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/info_row.dart';
import 'package:intecworks/common/widgets/trust_indicator.dart';
import 'package:intecworks/pages/auth/bloc/auth_bloc.dart';
import 'package:intecworks/pages/auth/bloc/auth_event.dart';
import 'bloc/artisan_profile_bloc.dart';
import 'bloc/artisan_profile_event.dart';
import 'bloc/artisan_profile_state.dart';

class ArtisanProfilePage extends StatefulWidget {
  const ArtisanProfilePage({super.key});

  @override
  State<ArtisanProfilePage> createState() => _ArtisanProfilePageState();
}

class _ArtisanProfilePageState extends State<ArtisanProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<ArtisanProfileBloc>().add(const ArtisanProfileLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.editArtisanProfile),
          ),
        ],
      ),
      body: BlocBuilder<ArtisanProfileBloc, ArtisanProfileState>(
        builder: (context, state) {
          if (state.status == ArtisanProfileStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          final profile = state.profile;
          if (profile == null) {
            return const Center(child: Text('Profile not available'));
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<ArtisanProfileBloc>().add(
                const ArtisanProfileRefreshed(),
              );
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // ── Trust score card ──
                GestureDetector(
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.trustScore),
                  child: TrustIndicator(
                    score: profile.trustScore,
                    tier: profile.tier,
                  ),
                ),
                const SizedBox(height: 20),

                // ── Profile details ──
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Profile Details',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      InfoRow(
                        label: 'Availability',
                        value: profile.isAvailable
                            ? 'Available'
                            : 'Unavailable',
                        valueColor: profile.isAvailable
                            ? AppColors.success
                            : AppColors.error,
                      ),
                      InfoRow(
                        label: 'Active Jobs',
                        value: '${profile.currentActiveJobs}',
                      ),
                      InfoRow(
                        label: 'Scheduled',
                        value: '${profile.currentScheduledJobs}',
                      ),
                      InfoRow(
                        label: 'Slots Left',
                        value: '${profile.remainingSlots}',
                        valueColor: profile.canAcceptJob
                            ? AppColors.success
                            : AppColors.error,
                      ),
                      InfoRow(
                        label: 'Service Radius',
                        value: '${profile.serviceRadius} km',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // ── Skill Categories ──
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Skill Categories',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (profile.skillCategories.isEmpty)
                        const Text(
                          'No skills added yet',
                          style: TextStyle(color: AppColors.secondaryText),
                        )
                      else
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: profile.skillCategories
                              .map(
                                (skill) => Chip(
                                  label: Text(skill),
                                  backgroundColor: AppColors.primary.withValues(
                                    alpha: 0.08,
                                  ),
                                  labelStyle: const TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // ── Quick links ──
                _QuickLink(
                  icon: Icons.monetization_on_outlined,
                  title: 'Earnings & Wallet',
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.earningsArtisan),
                ),
                _QuickLink(
                  icon: Icons.star_outline,
                  title: 'Trust Score Details',
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.trustScore),
                ),
                _QuickLink(
                  icon: Icons.settings_outlined,
                  title: 'Settings',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.settings),
                ),
                const SizedBox(height: 16),

                // ── Logout ──
                OutlinedButton.icon(
                  onPressed: () {
                    context.read<AuthBloc>().add(const AuthLogoutRequested());
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.login,
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.logout, color: AppColors.error),
                  label: const Text(
                    'Logout',
                    style: TextStyle(color: AppColors.error),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.error),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _QuickLink extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _QuickLink({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: const Icon(
          Icons.chevron_right,
          color: AppColors.tertiaryText,
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
