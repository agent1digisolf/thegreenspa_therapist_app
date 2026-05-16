import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../env/app_constants.dart';
import 'api_response.dart';

/// HTTP client tuned for The Green Spa tablet API.
///
/// Port of the FF custom action `baseAPI`:
/// - Base URL trimmed of trailing slash
/// - 15s timeout
/// - `X-Device-Token` header injected when a device token is present
///   (replaces the old dual `Authorization: Bearer` + `X-Device-Token`
///   combo that triggered JWT-middleware 401s)
/// - Response envelope `{ meta, data }` parsed; success codes 20000/20100
/// - No SSL `badCertificateCallback` bypass (security fix from earlier)
class ApiClient {
  ApiClient({Dio? dio, String? deviceToken})
      : _dio = dio ?? _buildDio(),
        _deviceToken = deviceToken;

  final Dio _dio;
  String? _deviceToken;

  set deviceToken(String? token) => _deviceToken = token;
  String? get deviceToken => _deviceToken;

  static Dio _buildDio() {
    final rawUrl = AppConstants.baseUrl;
    final baseUrl =
        rawUrl.endsWith('/') ? rawUrl.substring(0, rawUrl.length - 1) : rawUrl;

    return Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: AppConstants.requestTimeout,
        receiveTimeout: AppConstants.requestTimeout,
        sendTimeout: AppConstants.requestTimeout,
        headers: const {
          'content-type': 'application/json',
          'accept': 'application/json',
        },
        validateStatus: (_) => true, // We handle status codes ourselves.
      ),
    );
  }

  Future<ApiResponse<Map<String, dynamic>>> request(
    String endpoint,
    String method, {
    Object? body,
  }) async {
    final headers = <String, String>{};
    final token = _deviceToken;
    if (token != null && token.isNotEmpty) {
      headers['X-Device-Token'] = token;
    }

    try {
      final response = await _dio.request<dynamic>(
        endpoint,
        data: body,
        options: Options(method: method.toUpperCase(), headers: headers),
      );

      final statusCode = response.statusCode ?? 0;

      // For ALL status codes try to extract backend's meta.message first.
      // The server-side envelope `{ meta: { success, code, message } }` is
      // the source of truth for human-readable Indonesian error text.
      String? backendMessage;
      Map<String, dynamic>? backendData;
      int? backendCode;
      if (response.data is Map<String, dynamic>) {
        final jr = response.data as Map<String, dynamic>;
        final m = jr['meta'] as Map<String, dynamic>? ?? const {};
        backendMessage = m['message']?.toString();
        backendCode = m['code'] is int ? m['code'] as int : null;
        if (jr['data'] is Map<String, dynamic>) {
          backendData = jr['data'] as Map<String, dynamic>;
        }
      }

      if (statusCode == 401) {
        return ApiResponse.failure(
          backendMessage ?? 'Sesi login Anda telah berakhir.',
          statusCode: 401,
          backendCode: backendCode,
        );
      }
      if (statusCode == 403) {
        return ApiResponse.failure(
          backendMessage ?? 'Anda tidak memiliki akses.',
          statusCode: 403,
          backendCode: backendCode,
        );
      }
      if (statusCode == 404) {
        return ApiResponse.failure(
          backendMessage ?? 'Tidak ditemukan.',
          statusCode: 404,
          backendCode: backendCode,
          data: backendData,
        );
      }
      if (statusCode >= 500) {
        return ApiResponse.failure(
          backendMessage ?? 'Server sedang bermasalah. Coba lagi nanti.',
          statusCode: statusCode,
          backendCode: backendCode,
        );
      }

      final data = response.data;
      if (data == null || (data is String && data.trim().isEmpty)) {
        if (statusCode >= 200 && statusCode < 300) {
          return ApiResponse.success(
            const <String, dynamic>{'success': true},
            statusCode: statusCode,
          );
        }
        return ApiResponse.failure(
          'Server mengembalikan respons kosong.',
          statusCode: statusCode,
        );
      }

      // For 2xx responses, use the values we already pulled at the top of
      // the method (backendCode, backendMessage, backendData are in scope).
      final isSuccessBackendCode =
          backendCode == 20000 || backendCode == 20100;
      final jsonRes =
          data is Map<String, dynamic> ? data : const <String, dynamic>{};
      final payload = jsonRes['data'];

      if (!isSuccessBackendCode) {
        return ApiResponse.failure(
          backendMessage ?? 'Terjadi kesalahan.',
          statusCode: statusCode,
          backendCode: backendCode,
          data: payload is Map<String, dynamic> ? payload : null,
        );
      }

      return ApiResponse.success(
        payload is Map<String, dynamic>
            ? payload
            : <String, dynamic>{'value': payload},
        statusCode: statusCode,
        backendCode: backendCode,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        return ApiResponse.failure(
          'Tidak ada koneksi internet. Periksa koneksi Anda.',
        );
      }
      return ApiResponse.failure(
        'Terjadi kesalahan tidak terduga: ${e.message}',
      );
    } catch (e) {
      return ApiResponse.failure(
        'Terjadi kesalahan tidak terduga.',
      );
    }
  }
}

/// Riverpod provider — singleton ApiClient. Inject device token from
/// device-token repository when wired up.
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});
