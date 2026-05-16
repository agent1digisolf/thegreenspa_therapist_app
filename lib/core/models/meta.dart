class Meta {
  const Meta({
    required this.success,
    required this.code,
    required this.message,
  });

  final bool success;
  final int code;
  final String message;

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        success: json['success'] as bool? ?? false,
        code: json['code'] as int? ?? 0,
        message: json['message']?.toString() ?? '',
      );
}
