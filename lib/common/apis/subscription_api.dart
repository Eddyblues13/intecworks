// ── Subscription API ──
import 'package:intecworks/common/utils/http_util.dart';

class SubscriptionAPI {
  SubscriptionAPI._();

  /// Check current subscription status.
  static Future<Map<String, dynamic>> checkStatus() async {
    final response = await HttpUtil().get('subscription/status');
    return response ?? {};
  }

  /// Purchase a subscription plan.
  static Future<Map<String, dynamic>> purchase(String planId) async {
    final response = await HttpUtil().post(
      'subscription/purchase',
      data: {'planId': planId},
    );
    return response ?? {};
  }

  /// Renew an existing subscription.
  static Future<Map<String, dynamic>> renew() async {
    final response = await HttpUtil().post('subscription/renew');
    return response ?? {};
  }
}
