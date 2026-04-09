import 'dart:convert';

/// Types of events from the device
enum DeviceEventType {
  alert,
  status,
  tripStart,
  tripEnd,
  heartbeat,
}

/// Alert types
enum AlertEventType {
  drowsy,
  yawn,
  distracted,
  phoneUse,
  eyesClosed,
  headDown,
}

/// Alert severity
enum AlertEventSeverity {
  low,
  medium,
  high,
  critical,
}

/// Driver status
enum DriverStatusType {
  safe,
  warning,
  drowsy,
}

/// Base class for device events
abstract class DeviceEvent {
  final DeviceEventType type;
  final DateTime timestamp;

  const DeviceEvent({
    required this.type,
    required this.timestamp,
  });

  factory DeviceEvent.fromJson(String jsonString) {
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    final type = json['type'] as String;

    switch (type) {
      case 'ALERT':
        return AlertEvent.fromMap(json['data'] as Map<String, dynamic>);
      case 'STATUS':
        return DeviceStatusUpdate.fromMap(json['data'] as Map<String, dynamic>);
      case 'TRIP_START':
        return TripStartEvent.fromMap(json['data'] as Map<String, dynamic>);
      case 'TRIP_END':
        return TripEndEvent.fromMap(json['data'] as Map<String, dynamic>);
      default:
        throw UnimplementedError('Unknown event type: $type');
    }
  }
}

/// Alert event from device
class AlertEvent extends DeviceEvent {
  final AlertEventType alertType;
  final AlertEventSeverity severity;
  final double confidence;

  const AlertEvent({
    required this.alertType,
    required this.severity,
    required this.confidence,
    required super.timestamp,
  }) : super(type: DeviceEventType.alert);

  factory AlertEvent.fromMap(Map<String, dynamic> map) {
    return AlertEvent(
      alertType: _parseAlertType(map['alert_type'] as String),
      severity: _parseSeverity(map['severity'] as String),
      confidence: (map['confidence'] as num).toDouble(),
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        (map['timestamp'] as int) * 1000,
      ),
    );
  }

  static AlertEventType _parseAlertType(String type) {
    switch (type.toUpperCase()) {
      case 'DROWSY':
        return AlertEventType.drowsy;
      case 'YAWN':
        return AlertEventType.yawn;
      case 'DISTRACTED':
        return AlertEventType.distracted;
      case 'PHONE_USE':
        return AlertEventType.phoneUse;
      case 'EYES_CLOSED':
        return AlertEventType.eyesClosed;
      case 'HEAD_DOWN':
        return AlertEventType.headDown;
      default:
        return AlertEventType.distracted;
    }
  }

  static AlertEventSeverity _parseSeverity(String severity) {
    switch (severity.toUpperCase()) {
      case 'LOW':
        return AlertEventSeverity.low;
      case 'MEDIUM':
        return AlertEventSeverity.medium;
      case 'HIGH':
        return AlertEventSeverity.high;
      case 'CRITICAL':
        return AlertEventSeverity.critical;
      default:
        return AlertEventSeverity.medium;
    }
  }
}

/// Device status update
class DeviceStatusUpdate extends DeviceEvent {
  final DriverStatusType driverStatus;
  final bool driveActive;
  final int uptimeSeconds;

  const DeviceStatusUpdate({
    required this.driverStatus,
    required this.driveActive,
    required this.uptimeSeconds,
    required super.timestamp,
  }) : super(type: DeviceEventType.status);

  factory DeviceStatusUpdate.fromMap(Map<String, dynamic> map) {
    return DeviceStatusUpdate(
      driverStatus: _parseDriverStatus(map['state'] as String),
      driveActive: map['drive_active'] as bool,
      uptimeSeconds: map['uptime_seconds'] as int,
      timestamp: DateTime.now(),
    );
  }

  factory DeviceStatusUpdate.fromJson(String jsonString) {
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    return DeviceStatusUpdate.fromMap(json['data'] as Map<String, dynamic>);
  }

  static DriverStatusType _parseDriverStatus(String status) {
    switch (status.toUpperCase()) {
      case 'SAFE':
        return DriverStatusType.safe;
      case 'WARNING':
        return DriverStatusType.warning;
      case 'DROWSY':
        return DriverStatusType.drowsy;
      default:
        return DriverStatusType.safe;
    }
  }
}

/// Trip started event
class TripStartEvent extends DeviceEvent {
  final String tripId;

  const TripStartEvent({
    required this.tripId,
    required super.timestamp,
  }) : super(type: DeviceEventType.tripStart);

  factory TripStartEvent.fromMap(Map<String, dynamic> map) {
    return TripStartEvent(
      tripId: map['trip_id'] as String,
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        (map['timestamp'] as int) * 1000,
      ),
    );
  }
}

/// Trip ended event
class TripEndEvent extends DeviceEvent {
  final String tripId;
  final int durationSeconds;
  final int alertCount;

  const TripEndEvent({
    required this.tripId,
    required this.durationSeconds,
    required this.alertCount,
    required super.timestamp,
  }) : super(type: DeviceEventType.tripEnd);

  factory TripEndEvent.fromMap(Map<String, dynamic> map) {
    return TripEndEvent(
      tripId: map['trip_id'] as String,
      durationSeconds: map['duration_seconds'] as int,
      alertCount: map['alert_count'] as int,
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        (map['timestamp'] as int) * 1000,
      ),
    );
  }
}
