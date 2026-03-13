import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/info_row.dart';
import 'package:intecworks/global.dart';
import 'bloc/client_profile_bloc.dart';
import 'bloc/client_profile_event.dart';
import 'bloc/client_profile_state.dart';

class ClientProfilePage extends StatefulWidget {
  const ClientProfilePage({super.key});

  @override
  State<ClientProfilePage> createState() => _ClientProfilePageState();
}

class _ClientProfilePageState extends State<ClientProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<ClientProfileBloc>().add(ClientProfileLoaded());
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    await Global.storageService.clearSession();
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
    }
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
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout),
        ],
      ),
      body: BlocConsumer<ClientProfileBloc, ClientProfileState>(
        listener: (context, state) {
          if (state.status == ClientProfileStatus.updated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Profile updated'),
                backgroundColor: AppColors.success,
              ),
            );
          }
          if (state.status == ClientProfileStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? 'Something went wrong'),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.status == ClientProfileStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          final user = state.user;
          if (user == null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Could not load profile'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context.read<ClientProfileBloc>().add(
                      ClientProfileLoaded(),
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<ClientProfileBloc>().add(ClientProfileLoaded());
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // ── Avatar + name ──
                Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 48,
                        backgroundColor: AppColors.primary.withValues(
                          alpha: 0.1,
                        ),
                        backgroundImage: user.avatarUrl != null
                            ? NetworkImage(user.avatarUrl!)
                            : null,
                        child: user.avatarUrl == null
                            ? Text(
                                user.fullName.isNotEmpty
                                    ? user.fullName[0].toUpperCase()
                                    : '?',
                                style: const TextStyle(
                                  fontSize: 36,
                                  color: AppColors.primary,
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        user.fullName,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user.email,
                        style: const TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // ── Account info card ──
                Container(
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Account Information',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Divider(height: 24),
                      InfoRow(label: 'Phone', value: user.phone),
                      InfoRow(
                        label: 'Location',
                        value: user.location ?? 'Not set',
                      ),
                      InfoRow(
                        label: 'Role',
                        value: user.role.name.toUpperCase(),
                      ),
                      InfoRow(label: 'Status', value: user.accountStatus.name),
                      if (user.createdAt != null)
                        InfoRow(
                          label: 'Member since',
                          value:
                              '${user.createdAt!.day}/${user.createdAt!.month}/${user.createdAt!.year}',
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // ── Quick links ──
                _buildMenuTile(
                  icon: Icons.work_history_outlined,
                  title: 'Completed Jobs',
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.clientCompletedJobs,
                  ),
                ),
                _buildMenuTile(
                  icon: Icons.payment_outlined,
                  title: 'Payments',
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.clientPayments),
                ),
                _buildMenuTile(
                  icon: Icons.favorite_border,
                  title: 'Favourite Artisans',
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.favoriteArtisans),
                ),
                _buildMenuTile(
                  icon: Icons.lock_outline,
                  title: 'Change Password',
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.clientChangePassword,
                  ),
                ),
                const SizedBox(height: 16),

                // ── Logout ──
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.logout, color: AppColors.error),
                    label: const Text(
                      'Log Out',
                      style: TextStyle(color: AppColors.error),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.error),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: _logout,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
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
