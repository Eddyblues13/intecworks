// ── Supplier API ──
// All supplier-specific endpoints consolidated.
import 'package:intecworks/common/utils/http_util.dart';

class SupplierAPI {
  SupplierAPI._();

  // ═══════════════════════════════════════════════════════
  //  DASHBOARD
  // ═══════════════════════════════════════════════════════

  /// Fetch dashboard summary: profile, stats, incoming requests, active orders.
  static Future<Map<String, dynamic>> getDashboard() async {
    final response = await HttpUtil().get('supplier/dashboard');
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  MATERIAL REQUESTS (INCOMING)
  // ═══════════════════════════════════════════════════════

  /// Get list of incoming material requests.
  static Future<List<dynamic>> getIncomingRequests({
    String? status,
    int page = 1,
  }) async {
    final query = <String, dynamic>{'page': page};
    if (status != null) query['status'] = status;
    final response = await HttpUtil().get(
      'supplier/material-requests',
      queryParameters: query,
    );
    return (response is List) ? response : [];
  }

  /// Get single material request detail.
  static Future<Map<String, dynamic>> getRequestDetail(
    String requestId,
  ) async {
    final response = await HttpUtil().get(
      'supplier/material-requests/$requestId',
    );
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  SUPPLIER QUOTES
  // ═══════════════════════════════════════════════════════

  /// Create a quote for a material request.
  static Future<Map<String, dynamic>> createQuote({
    required String requestId,
    required Map<String, dynamic> data,
  }) async {
    final response = await HttpUtil().post(
      'supplier/material-requests/$requestId/quote',
      data: data,
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Get list of all quotes submitted by this supplier.
  static Future<List<dynamic>> getMyQuotes({int page = 1}) async {
    final response = await HttpUtil().get(
      'supplier/quotes',
      queryParameters: {'page': page},
    );
    return (response is List) ? response : [];
  }

  /// Get single quote detail.
  static Future<Map<String, dynamic>> getQuoteDetail(String quoteId) async {
    final response = await HttpUtil().get('supplier/quotes/$quoteId');
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  ORDERS
  // ═══════════════════════════════════════════════════════

  /// Get supplier orders.
  static Future<List<dynamic>> getOrders({
    String? status,
    int page = 1,
  }) async {
    final query = <String, dynamic>{'page': page};
    if (status != null) query['status'] = status;
    final response = await HttpUtil().get(
      'supplier/orders',
      queryParameters: query,
    );
    return (response is List) ? response : [];
  }

  /// Get single order detail.
  static Future<Map<String, dynamic>> getOrderDetail(String orderId) async {
    final response = await HttpUtil().get('supplier/orders/$orderId');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Mark order as out for delivery.
  static Future<Map<String, dynamic>> markOutForDelivery(
    String orderId,
  ) async {
    final response = await HttpUtil().post(
      'supplier/orders/$orderId/out-for-delivery',
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Upload delivery proof.
  static Future<Map<String, dynamic>> uploadDeliveryProof({
    required String orderId,
    required List<String> imageUrls,
    String? notes,
  }) async {
    final response = await HttpUtil().post(
      'supplier/orders/$orderId/delivery-proof',
      data: {'images': imageUrls, 'notes': notes},
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Mark order as delivered.
  static Future<Map<String, dynamic>> markDelivered(String orderId) async {
    final response = await HttpUtil().post(
      'supplier/orders/$orderId/delivered',
    );
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  PRODUCT CATALOG
  // ═══════════════════════════════════════════════════════

  /// Get supplier's product catalog.
  static Future<List<dynamic>> getProducts({int page = 1}) async {
    final response = await HttpUtil().get(
      'supplier/products',
      queryParameters: {'page': page},
    );
    return (response is List) ? response : [];
  }

  /// Get single product detail.
  static Future<Map<String, dynamic>> getProductDetail(
    String productId,
  ) async {
    final response = await HttpUtil().get('supplier/products/$productId');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Create a new product.
  static Future<Map<String, dynamic>> createProduct(
    Map<String, dynamic> data,
  ) async {
    final response = await HttpUtil().post('supplier/products', data: data);
    return response is Map<String, dynamic> ? response : {};
  }

  /// Update an existing product.
  static Future<Map<String, dynamic>> updateProduct({
    required String productId,
    required Map<String, dynamic> data,
  }) async {
    final response = await HttpUtil().put(
      'supplier/products/$productId',
      data: data,
    );
    return response is Map<String, dynamic> ? response : {};
  }

  /// Delete a product.
  static Future<Map<String, dynamic>> deleteProduct(String productId) async {
    final response = await HttpUtil().delete('supplier/products/$productId');
    return response is Map<String, dynamic> ? response : {};
  }

  // ═══════════════════════════════════════════════════════
  //  WALLET / EARNINGS
  // ═══════════════════════════════════════════════════════

  /// Get wallet summary.
  static Future<Map<String, dynamic>> getWallet() async {
    final response = await HttpUtil().get('supplier/wallet');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Get transaction history.
  static Future<List<dynamic>> getTransactions({int page = 1}) async {
    final response = await HttpUtil().get(
      'supplier/wallet/transactions',
      queryParameters: {'page': page},
    );
    return (response is List) ? response : [];
  }

  // ═══════════════════════════════════════════════════════
  //  PROFILE
  // ═══════════════════════════════════════════════════════

  /// Get supplier profile.
  static Future<Map<String, dynamic>> getProfile() async {
    final response = await HttpUtil().get('supplier/profile');
    return response is Map<String, dynamic> ? response : {};
  }

  /// Update supplier profile.
  static Future<Map<String, dynamic>> updateProfile(
    Map<String, dynamic> data,
  ) async {
    final response = await HttpUtil().put('supplier/profile', data: data);
    return response is Map<String, dynamic> ? response : {};
  }

  /// Get compliance score details.
  static Future<Map<String, dynamic>> getComplianceScore() async {
    final response = await HttpUtil().get('supplier/compliance-score');
    return response is Map<String, dynamic> ? response : {};
  }
}
