// ── Materials API ──
import 'package:intecworks/common/utils/http_util.dart';

class MaterialsAPI {
  MaterialsAPI._();

  /// Artisan: create a material request.
  static Future<Map<String, dynamic>> createRequest(
    Map<String, dynamic> data,
  ) async {
    final response = await HttpUtil().post('materials/request', data: data);
    return response ?? {};
  }

  /// Get material request details.
  static Future<Map<String, dynamic>> getRequest(String requestId) async {
    final response = await HttpUtil().get('materials/request/$requestId');
    return response ?? {};
  }

  /// Supplier: submit a quote for a material request.
  static Future<Map<String, dynamic>> submitSupplierQuote({
    required String requestId,
    required Map<String, dynamic> quoteData,
  }) async {
    final response = await HttpUtil().post(
      'materials/request/$requestId/quote',
      data: quoteData,
    );
    return response ?? {};
  }

  /// Artisan: select a supplier.
  static Future<Map<String, dynamic>> selectSupplier({
    required String requestId,
    required String supplierId,
  }) async {
    final response = await HttpUtil().post(
      'materials/request/$requestId/select-supplier',
      data: {'supplierId': supplierId},
    );
    return response ?? {};
  }

  /// Supplier: mark order as delivered.
  static Future<Map<String, dynamic>> markDelivered({
    required String orderId,
    required Map<String, dynamic> deliveryProof,
  }) async {
    final response = await HttpUtil().post(
      'materials/order/$orderId/delivered',
      data: deliveryProof,
    );
    return response ?? {};
  }

  /// Artisan: confirm delivery received.
  static Future<Map<String, dynamic>> confirmDelivery(String orderId) async {
    final response = await HttpUtil().post(
      'materials/order/$orderId/confirm-delivery',
    );
    return response ?? {};
  }
}
