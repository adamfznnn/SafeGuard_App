class EmergencyLog {
  final int? id;
  final String
  eventType; // Contoh: "Fall Detected", "Shake Alert", "Manual SOS"
  final DateTime timestamp;
  final double latitude;
  final double longitude;
  final String status; // Contoh: "Sent", "Cancelled", "Pending"

  EmergencyLog({
    this.id,
    required this.eventType,
    required this.timestamp,
    required this.latitude,
    required this.longitude,
    this.status = "Pending",
  });

  factory EmergencyLog.fromMap(Map<String, dynamic> map) {
    return EmergencyLog(
      id: map['id'],
      eventType: map['event_type'],
      timestamp: DateTime.parse(map['timestamp']),
      latitude: map['latitude'],
      longitude: map['longitude'],
      status: map['status'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'event_type': eventType,
      'timestamp': timestamp.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'status': status,
    };
  }
}
