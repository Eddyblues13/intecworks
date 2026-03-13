// ── Profile API ──
import 'package:intecworks/common/utils/http_util.dart';

class ProfileAPI {
  ProfileAPI._();

  /// Get current user profile.
  static Future<Map<String, dynamic>> getProfile() async {
    final response = await HttpUtil().get('profile');
    return response ?? {};
  }

  /// Update profile.
  static Future<Map<String, dynamic>> updateProfile(
    Map<String, dynamic> data,
  ) async {
    final response = await HttpUtil().put('profile', data: data);
    return response ?? {};
  }

  /// Get wallet/transaction history.
  static Future<List<dynamic>> getTransactions({int page = 1}) async {
    final response = await HttpUtil().get(
      'profile/transactions',
      queryParameters: {'page': page},
    );
    return (response as List?) ?? [];
  }

  /// Get reviews.
  static Future<List<dynamic>> getReviews(String userId) async {
    final response = await HttpUtil().get('profile/$userId/reviews');
    return (response as List?) ?? [];
  }

  /// Submit a review.
  static Future<Map<String, dynamic>> submitReview(
    Map<String, dynamic> data,
  ) async {
    final response = await HttpUtil().post('reviews', data: data);
    return response ?? {};
  }

  /// Get trust score.
  static Future<Map<String, dynamic>> getTrustScore(String userId) async {
    final response = await HttpUtil().get('profile/$userId/trust-score');
    return response ?? {};
  }
}
