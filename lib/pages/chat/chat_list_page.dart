import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/empty_state_widget.dart';
import 'bloc/chat_list_bloc.dart';
import 'bloc/chat_list_event.dart';
import 'bloc/chat_list_state.dart';

class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {
  @override
  void initState() {
    super.initState();
    context.read<ChatListBloc>().add(const ChatListLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Messages'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: BlocBuilder<ChatListBloc, ChatListState>(
        builder: (context, state) {
          if (state.status == ChatListStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == ChatListStatus.error) {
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
                  Text(state.errorMessage ?? 'Failed to load conversations'),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () => context.read<ChatListBloc>().add(
                      const ChatListRefreshed(),
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state.conversations.isEmpty) {
            return const EmptyStateWidget(
              icon: Icons.chat_bubble_outline,
              title: 'No conversations yet',
              subtitle:
                  'Your chats with clients and artisans will appear here.',
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<ChatListBloc>().add(const ChatListRefreshed());
            },
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: state.conversations.length,
              separatorBuilder: (_, __) => const Divider(
                height: 1,
                indent: 76,
                color: AppColors.divider,
              ),
              itemBuilder: (context, index) {
                final chat = state.conversations[index];
                return _ChatTile(
                  thread: chat,
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.chatConversation,
                    arguments: chat,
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

// ══════════════════════════════════════════════════════════════
//  CHAT LIST TILE
// ══════════════════════════════════════════════════════════════

class _ChatTile extends StatelessWidget {
  final ChatThread thread;
  final VoidCallback onTap;

  const _ChatTile({required this.thread, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final hasUnread = thread.unreadCount > 0;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            // ── Avatar ──
            _buildAvatar(),
            const SizedBox(width: 14),

            // ── Content ──
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name & time row
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          thread.participantName ?? 'Unknown',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: hasUnread
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: AppColors.primaryText,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (thread.lastMessageAt != null)
                        Text(
                          _formatTime(thread.lastMessageAt!),
                          style: TextStyle(
                            fontSize: 12,
                            color: hasUnread
                                ? AppColors.primary
                                : AppColors.tertiaryText,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // Role badge + job info
                  if (thread.participantRole != null ||
                      thread.jobDescription != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Row(
                        children: [
                          if (thread.participantRole != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: _roleColor(
                                  thread.participantRole!,
                                ).withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                _capitalise(thread.participantRole!),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: _roleColor(thread.participantRole!),
                                ),
                              ),
                            ),
                          if (thread.participantRole != null &&
                              thread.jobDescription != null)
                            const SizedBox(width: 6),
                          if (thread.jobDescription != null)
                            Expanded(
                              child: Text(
                                thread.jobDescription!,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.tertiaryText,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                      ),
                    ),

                  // Last message preview
                  Row(
                    children: [
                      if (thread.isFlagged)
                        const Padding(
                          padding: EdgeInsets.only(right: 4),
                          child: Icon(
                            Icons.flag,
                            size: 14,
                            color: AppColors.error,
                          ),
                        ),
                      Expanded(
                        child: Text(
                          thread.lastMessage ?? 'No messages yet',
                          style: TextStyle(
                            fontSize: 14,
                            color: hasUnread
                                ? AppColors.primaryText
                                : AppColors.secondaryText,
                            fontWeight: hasUnread
                                ? FontWeight.w500
                                : FontWeight.normal,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      // Unread badge
                      if (hasUnread) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            thread.unreadCount > 99
                                ? '99+'
                                : '${thread.unreadCount}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Stack(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: AppColors.primary.withValues(alpha: 0.12),
          backgroundImage: thread.participantAvatar != null
              ? NetworkImage(thread.participantAvatar!)
              : null,
          child: thread.participantAvatar == null
              ? Text(
                  _initials(thread.participantName ?? '?'),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                )
              : null,
        ),
        // Online dot — could later be driven by presence data
      ],
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  String _formatTime(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 1) return 'now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    if (diff.inDays < 7) return '${diff.inDays}d';
    return '${dt.day}/${dt.month}';
  }

  Color _roleColor(String role) {
    switch (role.toLowerCase()) {
      case 'artisan':
        return AppColors.success;
      case 'client':
        return AppColors.info;
      case 'supplier':
        return AppColors.warning;
      default:
        return AppColors.secondaryText;
    }
  }

  String _capitalise(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';
}
