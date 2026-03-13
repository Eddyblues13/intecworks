// ── Escrow API ──
import 'package:intecworks/common/utils/http_util.dart';

class EscrowAPI {
  EscrowAPI._();

  /// Get escrow details for a job.
  static Future<Map<String, dynamic>> getEscrow(String jobId) async {
    final response = await HttpUtil().get('escrow/$jobId');
    return response ?? {};
  }

  /// Fund escrow (client).
  static Future<Map<String, dynamic>> fundEscrow({
    required String jobId,
    required double amount,
    required String paymentMethod,
  }) async {
    final response = await HttpUtil().post(
      'escrow/fund',
      data: {'jobId': jobId, 'amount': amount, 'paymentMethod': paymentMethod},
    );
    return response ?? {};
  }

  /// Get escrow transaction history.
  static Future<List<dynamic>> getTransactions(String jobId) async {
    final response = await HttpUtil().get('escrow/$jobId/transactions');
    return (response as List?) ?? [];
  }
}
