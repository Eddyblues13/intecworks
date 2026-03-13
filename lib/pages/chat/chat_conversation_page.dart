import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/global.dart';
import 'bloc/chat_conversation_bloc.dart';
import 'bloc/chat_conversation_event.dart';
import 'bloc/chat_conversation_state.dart';

class ChatConversationPage extends StatefulWidget {
  final ChatThread thread;

  const ChatConversationPage({super.key, required this.thread});

  @override
  State<ChatConversationPage> createState() => _ChatConversationPageState();
}

class _ChatConversationPageState extends State<ChatConversationPage> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  late final String _currentUserId;

  @override
  void initState() {
    super.initState();
    _currentUserId =
        Global.storageService.getUserProfile()?.id.toString() ?? '';
    context.read<ChatConversationBloc>().add(
      ChatConversationLoaded(widget.thread.id),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: _buildAppBar(),
      body: Column(
        children: [
          // ── Job context bar ──
          if (widget.thread.jobDescription != null) _buildJobContextBar(),

          // ── Messages ──
          Expanded(
            child: BlocConsumer<ChatConversationBloc, ChatConversationState>(
              listener: (context, state) {
                // Auto-scroll to bottom on new message
                if (state.status == ChatConversationStatus.loaded &&
                    state.messages.isNotEmpty) {
                  _scrollToBottom();
                }
              },
              builder: (context, state) {
                if (state.status == ChatConversationStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.status == ChatConversationStatus.error) {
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
                        Text(state.errorMessage ?? 'Failed to load messages'),
                        const SizedBox(height: 16),
                        TextButton(
                          onPressed: () => context
                              .read<ChatConversationBloc>()
                              .add(ChatConversationRefreshed(widget.thread.id)),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                if (state.messages.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.chat_bubble_outline,
                            size: 56,
                            color: AppColors.disabled,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'No messages yet',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondaryText,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Send a message to start the conversation.',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.tertiaryText,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
                  itemCount: state.messages.length,
                  itemBuilder: (context, index) {
                    final msg = state.messages[index];
                    final isMe = msg.senderId == _currentUserId;
                    final showAvatar =
                        !isMe &&
                        (index == 0 ||
                            state.messages[index - 1].senderId != msg.senderId);
                    final showTimestamp =
                        index == 0 ||
                        _shouldShowTimestamp(
                          state.messages[index - 1].createdAt,
                          msg.createdAt,
                        );

                    return Column(
                      children: [
                        if (showTimestamp) _buildDateHeader(msg.createdAt),
                        if (msg.type == 'system')
                          _SystemBubble(content: msg.content)
                        else
                          _MessageBubble(
                            message: msg,
                            isMe: isMe,
                            showAvatar: showAvatar,
                            onFlag: () => context
                                .read<ChatConversationBloc>()
                                .add(ChatMessageFlagged(msg.id)),
                          ),
                      ],
                    );
                  },
                );
              },
            ),
          ),

          // ── Input bar ──
          _buildInputBar(),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  //  APP BAR
  // ═══════════════════════════════════════════════════════════

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.whiteText,
      titleSpacing: 0,
      title: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.white24,
            backgroundImage: widget.thread.participantAvatar != null
                ? NetworkImage(widget.thread.participantAvatar!)
                : null,
            child: widget.thread.participantAvatar == null
                ? Text(
                    _initials(widget.thread.participantName ?? '?'),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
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
                  widget.thread.participantName ?? 'Chat',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                if (widget.thread.participantRole != null)
                  Text(
                    _capitalise(widget.thread.participantRole!),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Colors.white70,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.more_vert),
          onPressed: () => _showChatOptions(context),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════
  //  JOB CONTEXT BAR
  // ═══════════════════════════════════════════════════════════

  Widget _buildJobContextBar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: AppColors.primary.withValues(alpha: 0.06),
      child: Row(
        children: [
          const Icon(Icons.work_outline, size: 16, color: AppColors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Job: ${widget.thread.jobDescription}',
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  //  INPUT BAR
  // ═══════════════════════════════════════════════════════════

  Widget _buildInputBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(
        8,
        8,
        8,
        8 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 6,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Attachment button
          IconButton(
            icon: const Icon(Icons.attach_file, color: AppColors.secondaryText),
            onPressed: _onAttachPressed,
          ),

          // Text input
          Expanded(
            child: Container(
              constraints: const BoxConstraints(maxHeight: 120),
              decoration: BoxDecoration(
                color: AppColors.secondaryBackground,
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: _controller,
                maxLines: null,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  hintText: 'Type a message…',
                  hintStyle: TextStyle(color: AppColors.tertiaryText),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                ),
                onSubmitted: (_) => _onSend(),
              ),
            ),
          ),
          const SizedBox(width: 6),

          // Send button
          BlocBuilder<ChatConversationBloc, ChatConversationState>(
            builder: (context, state) {
              final isSending = state.status == ChatConversationStatus.sending;
              return Container(
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: isSending
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.send, color: Colors.white, size: 20),
                  onPressed: isSending ? null : _onSend,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  //  HELPERS
  // ═══════════════════════════════════════════════════════════

  void _onSend() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    context.read<ChatConversationBloc>().add(
      ChatMessageSent(conversationId: widget.thread.id, content: text),
    );
    _controller.clear();
  }

  void _onAttachPressed() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: AppColors.info,
                  child: Icon(Icons.image, color: Colors.white),
                ),
                title: const Text('Photo'),
                subtitle: const Text('Share a photo from gallery'),
                onTap: () {
                  Navigator.pop(ctx);
                  // TODO: Image picker integration
                },
              ),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: AppColors.success,
                  child: Icon(Icons.camera_alt, color: Colors.white),
                ),
                title: const Text('Camera'),
                subtitle: const Text('Take a photo'),
                onTap: () {
                  Navigator.pop(ctx);
                  // TODO: Camera integration
                },
              ),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: AppColors.warning,
                  child: Icon(Icons.description, color: Colors.white),
                ),
                title: const Text('Document'),
                subtitle: const Text('Share a file'),
                onTap: () {
                  Navigator.pop(ctx);
                  // TODO: File picker integration
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  bool _shouldShowTimestamp(DateTime? prev, DateTime? curr) {
    if (prev == null || curr == null) return true;
    return curr.difference(prev).inMinutes > 15;
  }

  Widget _buildDateHeader(DateTime? dt) {
    if (dt == null) return const SizedBox.shrink();
    final now = DateTime.now();
    final diff = now.difference(dt);
    String label;
    if (diff.inDays == 0 && now.day == dt.day) {
      label = 'Today';
    } else if (diff.inDays == 1 || (diff.inDays == 0 && now.day != dt.day)) {
      label = 'Yesterday';
    } else {
      label = '${dt.day}/${dt.month}/${dt.year}';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.secondaryText,
            ),
          ),
        ),
      ),
    );
  }

  void _showChatOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.search),
                title: const Text('Search messages'),
                onTap: () => Navigator.pop(ctx),
              ),
              ListTile(
                leading: const Icon(
                  Icons.flag_outlined,
                  color: AppColors.error,
                ),
                title: const Text('Report conversation'),
                onTap: () => Navigator.pop(ctx),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  String _capitalise(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';
}

// ══════════════════════════════════════════════════════════════
//  MESSAGE BUBBLE
// ══════════════════════════════════════════════════════════════

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isMe;
  final bool showAvatar;
  final VoidCallback onFlag;

  const _MessageBubble({
    required this.message,
    required this.isMe,
    required this.showAvatar,
    required this.onFlag,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: isMe ? 60 : 0,
        right: isMe ? 0 : 60,
        bottom: 4,
      ),
      child: Row(
        mainAxisAlignment: isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // ── Other user avatar ──
          if (!isMe)
            showAvatar
                ? CircleAvatar(
                    radius: 14,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                    backgroundImage: message.senderAvatar != null
                        ? NetworkImage(message.senderAvatar!)
                        : null,
                    child: message.senderAvatar == null
                        ? Text(
                            (message.senderName ?? '?')[0].toUpperCase(),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          )
                        : null,
                  )
                : const SizedBox(width: 28),
          const SizedBox(width: 6),

          // ── Bubble ──
          Flexible(
            child: GestureDetector(
              onLongPress: () => _showMessageActions(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isMe ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(16),
                    topRight: const Radius.circular(16),
                    bottomLeft: Radius.circular(isMe ? 16 : 4),
                    bottomRight: Radius.circular(isMe ? 4 : 16),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.cardShadow,
                      blurRadius: 3,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image attachment
                    if (message.type == 'image' &&
                        message.attachments.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            message.attachments.first,
                            width: 200,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 200,
                              height: 120,
                              color: AppColors.disabled,
                              child: const Icon(Icons.broken_image),
                            ),
                          ),
                        ),
                      ),

                    // Text content
                    if (message.content.isNotEmpty)
                      Text(
                        message.content,
                        style: TextStyle(
                          fontSize: 15,
                          color: isMe ? Colors.white : AppColors.primaryText,
                          height: 1.35,
                        ),
                      ),

                    // Timestamp + read status
                    const SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (message.isMasked)
                          Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: Icon(
                              Icons.shield,
                              size: 12,
                              color: isMe
                                  ? Colors.white54
                                  : AppColors.tertiaryText,
                            ),
                          ),
                        Text(
                          _formatMsgTime(message.createdAt),
                          style: TextStyle(
                            fontSize: 11,
                            color: isMe
                                ? Colors.white60
                                : AppColors.tertiaryText,
                          ),
                        ),
                        if (isMe) ...[
                          const SizedBox(width: 4),
                          Icon(
                            message.isRead ? Icons.done_all : Icons.done,
                            size: 14,
                            color: message.isRead
                                ? const Color(0xFF4FC3F7)
                                : Colors.white54,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showMessageActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.copy),
                title: const Text('Copy'),
                onTap: () => Navigator.pop(ctx),
              ),
              if (!isMe)
                ListTile(
                  leading: const Icon(
                    Icons.flag_outlined,
                    color: AppColors.error,
                  ),
                  title: const Text('Report message'),
                  onTap: () {
                    Navigator.pop(ctx);
                    onFlag();
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatMsgTime(DateTime? dt) {
    if (dt == null) return '';
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}

// ══════════════════════════════════════════════════════════════
//  SYSTEM BUBBLE (e.g. "Escrow funded", "Job started")
// ══════════════════════════════════════════════════════════════

class _SystemBubble extends StatelessWidget {
  final String content;
  const _SystemBubble({required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.info.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.info_outline, size: 14, color: AppColors.info),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  content,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.info,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
