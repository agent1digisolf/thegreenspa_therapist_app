/// Standard backend response envelope:
/// `{ meta: { success, code, message }, data: T }`
///
/// Both `success(20000)` and `success(20100)` are treated as OK by the
/// FF tablet flow — preserve that semantic here.
class ApiResponse<T> {
  const ApiResponse({
    required this.isSuccess,
    this.data,
    this.errorMessage,
    this.statusCode,
    this.backendCode,
  });

  final bool isSuccess;
  final T? data;
  final String? errorMessage;
  final int? statusCode;
  final int? backendCode;

  factory ApiResponse.success(T data, {int? statusCode, int? backendCode}) {
    return ApiResponse(
      isSuccess: true,
      data: data,
      statusCode: statusCode,
      backendCode: backendCode,
    );
  }

  factory ApiResponse.failure(
    String message, {
    int? statusCode,
    int? backendCode,
    T? data,
  }) {
    return ApiResponse(
      isSuccess: false,
      errorMessage: message,
      statusCode: statusCode,
      backendCode: backendCode,
      data: data,
    );
  }
}
