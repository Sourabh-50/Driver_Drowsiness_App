/// Alert severity levels
enum AlertSeverity {
  low,
  medium,
  high,
  critical,
}

/// Alert types - what triggered the alert
enum AlertType {
  drowsy,
  yawn,
  distracted,
  phoneUse,
  eyesClosed,
  headDown,
  smoking,
}

/// Alert entity representing a single safety alert
class Alert {
  final String id;
  final AlertType type;
  final AlertSeverity severity;
  final DateTime timestamp;
  final String tripId;
  final bool acknowledged;
  final double? confidence;
  final String? deviceId;
  final double? latitude;
  final double? longitude;

  const Alert({
    required this.id,
    required this.type,
    required this.severity,
    required this.timestamp,
    required this.tripId,
    this.acknowledged = false,
    this.confidence,
    this.deviceId,
    this.latitude,
    this.longitude,
  });
}

/// Extension for display-friendly alert text
extension AlertTypeExtension on AlertType {
  String get displayName {
    switch (this) {
      case AlertType.drowsy:
        return 'Drowsiness Detected';
      case AlertType.yawn:
        return 'Yawning';
      case AlertType.distracted:
        return 'Distraction';
      case AlertType.phoneUse:
        return 'Phone Usage';
      case AlertType.eyesClosed:
        return 'Eyes Closed';
      case AlertType.headDown:
        return 'Head Down';
      case AlertType.smoking:
        return 'Smoking Detected';
    }
  }

  String get emoji {
    switch (this) {
      case AlertType.drowsy:
        return '😴';
      case AlertType.yawn:
        return '🥱';
      case AlertType.distracted:
        return '👀';
      case AlertType.phoneUse:
        return '📱';
      case AlertType.eyesClosed:
        return '😑';
      case AlertType.headDown:
        return '😔';
      case AlertType.smoking:
        return '🚬';
    }
  }
}

extension AlertSeverityExtension on AlertSeverity {
  String get displayName {
    switch (this) {
      case AlertSeverity.low:
        return 'Low';
      case AlertSeverity.medium:
        return 'Medium';
      case AlertSeverity.high:
        return 'High';
      case AlertSeverity.critical:
        return 'Critical';
    }
  }
}
