/// Trip status
enum TripStatus {
  active,
  completed,
  cancelled,
}

/// Trip entity representing a single driving session
class Trip {
  final String id;
  final String driverId;
  final String deviceId;
  final DateTime startTime;
  final DateTime? endTime;
  final TripStatus status;
  final int alertCount;
  final int drowsyAlerts;
  final int distractionAlerts;
  final double? distanceKm;
  final double? startLatitude;
  final double? startLongitude;
  final double? endLatitude;
  final double? endLongitude;
  final String? fromLocation;
  final String? toLocation;

  const Trip({
    required this.id,
    required this.driverId,
    required this.deviceId,
    required this.startTime,
    this.endTime,
    this.status = TripStatus.active,
    this.alertCount = 0,
    this.drowsyAlerts = 0,
    this.distractionAlerts = 0,
    this.distanceKm,
    this.startLatitude,
    this.startLongitude,
    this.endLatitude,
    this.endLongitude,
    this.fromLocation,
    this.toLocation,
  });
}

/// Extension for trip calculations
extension TripExtension on Trip {
  /// Get trip duration
  Duration get duration {
    final end = endTime ?? DateTime.now();
    return end.difference(startTime);
  }

  /// Get formatted duration string
  String get formattedDuration {
    final d = duration;
    if (d.inHours > 0) {
      return '${d.inHours}h ${d.inMinutes.remainder(60)}m';
    }
    return '${d.inMinutes}m';
  }

  /// Check if trip is currently active
  bool get isActive => status == TripStatus.active;

  /// Get safety score (0-100) based on alert frequency
  int get safetyScore {
    final minutes = duration.inMinutes;
    if (minutes == 0) return 100;
    
    // Calculate alerts per hour
    final alertsPerHour = (alertCount / minutes) * 60;
    
    // Score calculation: start at 100, deduct based on alerts
    var score = 100.0;
    score -= alertsPerHour * 5; // -5 points per alert per hour
    score -= drowsyAlerts * 3; // Additional penalty for drowsy alerts
    
    return score.clamp(0, 100).round();
  }
}
