// ── Chat API ──
// Shared chat endpoints for both client and artisan roles.
import 'package:intecworks/common/utils/http_util.dart';

class ChatAPI {
  ChatAPI._();

  /// Fetch all conversations for the current user.
  static Future<List<dynamic>> getConversations() async {
    final response = await HttpUtil().get('chat/conversations');
    return (response is List) ? response : [];
  }

  /// Fetch messages for a specific conversation.
  static Future<List<dynamic>> getMessages(
    String conversationId, {
    int page = 1,
  }) async {
    final response = await HttpUtil().get(
      'chat/conversations/$conversationId/messages',
      queryParameters: {'page': page},
    );
    return (response is List) ? response : [];
  }

  /// Send a message in a conversation.
  static Future<Map<String, dynamic>> sendMessage({
    required String conversationId,
    required String content,
    String type = 'text',
    List<String>? attachments,
  }) async {
    final response = await HttpUtil().post(
      'chat/conversations/$conversationId/messages',
      data: {
        'content': content,
        'type': type,
        if (attachments != null && attachments.isNotEmpty)
          'attachments': attachments,
      },
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Mark all messages in a conversation as read.
  static Future<void> markAsRead(String conversationId) async {
    await HttpUtil().post('chat/conversations/$conversationId/read');
  }

  /// Start a new conversation (e.g. from a job detail screen).
  static Future<Map<String, dynamic>> startConversation({
    required String jobId,
    required String participantId,
  }) async {
    final response = await HttpUtil().post(
      'chat/conversations',
      data: {'jobId': jobId, 'participantId': participantId},
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Flag a message (content policy violation).
  static Future<void> flagMessage(String messageId) async {
    await HttpUtil().post('chat/messages/$messageId/flag');
  }
}
