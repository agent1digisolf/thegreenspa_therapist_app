class LoginResponse {
  const LoginResponse({
    required this.userId,
    required this.email,
    required this.accessToken,
    required this.refreshToken,
    required this.expiredAt,
    required this.success,
    required this.message,
    required this.isProfileIncomplete,
    required this.code,
    required this.firebaseToken,
    required this.name,
  });

  final int userId;
  final String email;
  final String accessToken;
  final String refreshToken;
  final String expiredAt;
  final bool success;
  final String message;
  final bool isProfileIncomplete;
  final int code;
  final String firebaseToken;
  final String name;

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        userId: (json['userId'] as num?)?.toInt() ?? 0,
        email: json['email']?.toString() ?? '',
        accessToken: json['accessToken']?.toString() ?? '',
        refreshToken: json['refreshToken']?.toString() ?? '',
        expiredAt: json['expiredAt']?.toString() ?? '',
        success: json['success'] as bool? ?? false,
        message: json['message']?.toString() ?? '',
        isProfileIncomplete: json['isProfileIncomplete'] as bool? ?? false,
        code: (json['code'] as num?)?.toInt() ?? 0,
        firebaseToken: json['firebaseToken']?.toString() ?? '',
        name: json['name']?.toString() ?? '',
      );
}
