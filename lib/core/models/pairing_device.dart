class PairingDeviceData {
  const PairingDeviceData({
    required this.deviceId,
    required this.deviceToken,
    required this.deviceName,
    required this.roomId,
    required this.roomName,
  });

  final int deviceId;
  final String deviceToken;
  final String deviceName;
  final int roomId;
  final String roomName;

  factory PairingDeviceData.fromJson(Map<String, dynamic> json) =>
      PairingDeviceData(
        deviceId: json['deviceId'] as int? ?? 0,
        deviceToken: json['deviceToken']?.toString() ?? '',
        deviceName: json['deviceName']?.toString() ?? '',
        roomId: json['roomId'] as int? ?? 0,
        roomName: json['roomName']?.toString() ?? '',
      );
}

class PairingDeviceStatusData {
  const PairingDeviceStatusData({
    required this.deviceId,
    required this.deviceName,
    required this.roomId,
    required this.roomName,
    required this.roomStatus,
    required this.currentSessionId,
    required this.isOnline,
    required this.lastActiveAt,
  });

  final int deviceId;
  final String deviceName;
  final int roomId;
  final String roomName;
  final String roomStatus;
  final int currentSessionId;
  final bool isOnline;
  final String lastActiveAt;

  factory PairingDeviceStatusData.fromJson(Map<String, dynamic> json) =>
      PairingDeviceStatusData(
        deviceId: json['deviceId'] as int? ?? 0,
        deviceName: json['deviceName']?.toString() ?? '',
        roomId: json['roomId'] as int? ?? 0,
        roomName: json['roomName']?.toString() ?? '',
        roomStatus: json['roomStatus']?.toString() ?? '',
        currentSessionId: json['currentSessionId'] as int? ?? 0,
        isOnline: json['isOnline'] as bool? ?? false,
        lastActiveAt: json['lastActiveAt']?.toString() ?? '',
      );
}

class PairQRTokenData {
  const PairQRTokenData({
    required this.deviceId,
    required this.deviceToken,
    required this.deviceName,
    required this.roomId,
    required this.roomName,
  });

  final int deviceId;
  final String deviceToken;
  final String deviceName;
  final int roomId;
  final String roomName;

  factory PairQRTokenData.fromJson(Map<String, dynamic> json) =>
      PairQRTokenData(
        deviceId: json['deviceId'] as int? ?? 0,
        deviceToken: json['deviceToken']?.toString() ?? '',
        deviceName: json['deviceName']?.toString() ?? '',
        roomId: json['roomId'] as int? ?? 0,
        roomName: json['roomName']?.toString() ?? '',
      );
}
