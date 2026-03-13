// ── General API ──
// Shared endpoints: notifications, chat, favorites, saved locations, etc.
import 'package:intecworks/common/utils/http_util.dart';

class GeneralAPI {
  GeneralAPI._();

  /// Get notifications.
  static Future<List<dynamic>> getNotifications({int page = 1}) async {
    final response = await HttpUtil().get(
      'notifications',
      queryParameters: {'page': page},
    );
    return (response as List?) ?? [];
  }

  /// Mark notification as read.
  static Future<void> markNotificationRead(String notificationId) async {
    await HttpUtil().put('notifications/$notificationId/read');
  }

  /// Get chat threads.
  static Future<List<dynamic>> getChatThreads() async {
    final response = await HttpUtil().get('chat/threads');
    return (response as List?) ?? [];
  }

  /// Get messages for a chat thread.
  static Future<List<dynamic>> getChatMessages(
    String threadId, {
    int page = 1,
  }) async {
    final response = await HttpUtil().get(
      'chat/threads/$threadId/messages',
      queryParameters: {'page': page},
    );
    return (response as List?) ?? [];
  }

  /// Send a chat message.
  static Future<Map<String, dynamic>> sendMessage({
    required String threadId,
    required Map<String, dynamic> message,
  }) async {
    final response = await HttpUtil().post(
      'chat/threads/$threadId/messages',
      data: message,
    );
    return response ?? {};
  }

  /// Get favorite artisans.
  static Future<List<dynamic>> getFavorites() async {
    final response = await HttpUtil().get('favorites');
    return (response as List?) ?? [];
  }

  /// Toggle favorite.
  static Future<void> toggleFavorite(String artisanId) async {
    await HttpUtil().post('favorites/toggle', data: {'artisanId': artisanId});
  }

  /// Get saved locations.
  static Future<List<dynamic>> getSavedLocations() async {
    final response = await HttpUtil().get('saved-locations');
    return (response as List?) ?? [];
  }

  /// Save a location.
  static Future<Map<String, dynamic>> saveLocation(
    Map<String, dynamic> data,
  ) async {
    final response = await HttpUtil().post('saved-locations', data: data);
    return response ?? {};
  }

  /// Delete a saved location.
  static Future<void> deleteLocation(String locationId) async {
    await HttpUtil().delete('saved-locations/$locationId');
  }
}
