class LastVisited {
  const LastVisited({
    required this.sessionCode,
    required this.date,
    required this.rate,
  });

  final String sessionCode;
  final String date;
  final int rate;

  factory LastVisited.fromJson(Map<String, dynamic> json) => LastVisited(
        sessionCode: json['sessionCode']?.toString() ?? '',
        date: json['date']?.toString() ?? '',
        rate: (json['rate'] as num?)?.toInt() ?? 0,
      );
}
