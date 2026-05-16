import 'last_visited.dart';

/// Mirror of the FF struct `ClaimSessionDataStruct`. All 38 fields kept so
/// the response from `/tablet/sessions/claim-by-code` maps 1:1.
class ClaimSessionData {
  const ClaimSessionData({
    required this.id,
    required this.sessionCode,
    required this.saleCode,
    required this.memberName,
    required this.memberPhone,
    required this.therapistName,
    required this.serviceName,
    required this.serviceDuration,
    required this.roomId,
    required this.roomName,
    required this.status,
    required this.notes,
    required this.saleId,
    required this.saleItemId,
    required this.voucherId,
    required this.voucherCode,
    required this.therapistCode,
    required this.serviceVariantId,
    required this.serviceVariantName,
    required this.servicePrice,
    required this.sessionDate,
    required this.scheduledTime,
    required this.startTime,
    required this.endTime,
    required this.durationActual,
    required this.statusName,
    required this.rating,
    required this.ratingComment,
    required this.ratingAt,
    required this.commissionAmount,
    required this.commissionRate,
    required this.commissionBonus,
    required this.commissionIsPaid,
    required this.createdAt,
    required this.memberId,
    required this.therapistId,
    required this.bodyPreferences,
    required this.totalVisited,
    required this.lastVisited,
  });

  final int id;
  final String sessionCode;
  final String saleCode;
  final String memberName;
  final String memberPhone;
  final String therapistName;
  final String serviceName;
  final int serviceDuration;
  final int roomId;
  final String roomName;
  final String status;
  final String notes;
  final int saleId;
  final int saleItemId;
  final int voucherId;
  final String voucherCode;
  final String therapistCode;
  final int serviceVariantId;
  final String serviceVariantName;
  final double servicePrice;
  final String sessionDate;
  final String scheduledTime;
  final String startTime;
  final String endTime;
  final int durationActual;
  final String statusName;
  final int rating;
  final String ratingComment;
  final String ratingAt;
  final double commissionAmount;
  final double commissionRate;
  final double commissionBonus;
  final bool commissionIsPaid;
  final String createdAt;
  final int memberId;
  final int therapistId;
  final String bodyPreferences;
  final int totalVisited;
  final List<LastVisited> lastVisited;

  factory ClaimSessionData.fromJson(Map<String, dynamic> json) {
    final visitedList = json['lastVisited'] as List<dynamic>? ?? const [];
    return ClaimSessionData(
      id: (json['id'] as num?)?.toInt() ?? 0,
      sessionCode: json['sessionCode']?.toString() ?? '',
      saleCode: json['saleCode']?.toString() ?? '',
      memberName: json['memberName']?.toString() ?? '',
      memberPhone: json['memberPhone']?.toString() ?? '',
      therapistName: json['therapistName']?.toString() ?? '',
      serviceName: json['serviceName']?.toString() ?? '',
      serviceDuration: (json['serviceDuration'] as num?)?.toInt() ?? 0,
      roomId: (json['roomId'] as num?)?.toInt() ?? 0,
      roomName: json['roomName']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      notes: json['notes']?.toString() ?? '',
      saleId: (json['saleId'] as num?)?.toInt() ?? 0,
      saleItemId: (json['saleItemId'] as num?)?.toInt() ?? 0,
      voucherId: (json['voucherId'] as num?)?.toInt() ?? 0,
      voucherCode: json['voucherCode']?.toString() ?? '',
      therapistCode: json['therapistCode']?.toString() ?? '',
      serviceVariantId: (json['serviceVariantId'] as num?)?.toInt() ?? 0,
      serviceVariantName: json['serviceVariantName']?.toString() ?? '',
      servicePrice: (json['servicePrice'] as num?)?.toDouble() ?? 0.0,
      sessionDate: json['sessionDate']?.toString() ?? '',
      scheduledTime: json['scheduledTime']?.toString() ?? '',
      startTime: json['startTime']?.toString() ?? '',
      endTime: json['endTime']?.toString() ?? '',
      durationActual: (json['durationActual'] as num?)?.toInt() ?? 0,
      statusName: json['statusName']?.toString() ?? '',
      rating: (json['rating'] as num?)?.toInt() ?? 0,
      ratingComment: json['ratingComment']?.toString() ?? '',
      ratingAt: json['ratingAt']?.toString() ?? '',
      commissionAmount: (json['commissionAmount'] as num?)?.toDouble() ?? 0.0,
      commissionRate: (json['commissionRate'] as num?)?.toDouble() ?? 0.0,
      commissionBonus: (json['commissionBonus'] as num?)?.toDouble() ?? 0.0,
      commissionIsPaid: json['commissionIsPaid'] as bool? ?? false,
      createdAt: json['createdAt']?.toString() ?? '',
      memberId: (json['memberId'] as num?)?.toInt() ?? 0,
      therapistId: (json['therapistId'] as num?)?.toInt() ?? 0,
      bodyPreferences: json['bodyPreferences']?.toString() ?? '',
      totalVisited: (json['totalVisited'] as num?)?.toInt() ?? 0,
      lastVisited: visitedList
          .map((e) => LastVisited.fromJson(e as Map<String, dynamic>))
          .toList(growable: false),
    );
  }
}
