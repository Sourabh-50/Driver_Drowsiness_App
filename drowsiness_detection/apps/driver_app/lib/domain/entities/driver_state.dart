/// Driver status levels
enum DriverStatus {
  safe,
  warning,
  danger,
  critical,
}

/// Device connection state
enum DeviceConnectionState {
  disconnected,
  connecting,
  connected,
  error,
}

/// Drive state
enum DriveState {
  idle,
  starting,
  active,
  paused,
  ending,
}

/// Driver state entity
class DriverState {
  final DriverStatus status;
  final DeviceConnectionState connectionState;
  final DriveState driveState;
  final String? currentTripId;
  final double? alertnessLevel;
  final double? focusScore;

  const DriverState({
    required this.status,
    required this.connectionState,
    required this.driveState,
    this.currentTripId,
    this.alertnessLevel,
    this.focusScore,
  });
}

/// Extension for driver state
extension DriverStateExtension on DriverState {
  bool get isDriving => driveState == DriveState.active;
  bool get isConnected => connectionState == DeviceConnectionState.connected;
  bool get canStartDrive => isConnected && !isDriving;
  
  String get statusMessage {
    switch (status) {
      case DriverStatus.safe:
        return 'All Clear - Drive Safely';
      case DriverStatus.warning:
        return 'Stay Alert!';
      case DriverStatus.danger:
        return 'Danger - Pull Over';
      case DriverStatus.critical:
        return 'STOP IMMEDIATELY!';
    }
  }
}
