import 'dart:convert';

/// Base class for device commands
abstract class DeviceCommand {
  const DeviceCommand();

  String get command;
  Map<String, dynamic>? get params => null;

  String toJson() {
    final data = <String, dynamic>{'command': command};
    if (params != null) {
      data.addAll(params!);
    }
    return jsonEncode(data);
  }
}

/// Start drive monitoring command
class StartDriveCommand extends DeviceCommand {
  const StartDriveCommand();

  @override
  String get command => 'START_DRIVE';
}

/// Stop drive monitoring command
class StopDriveCommand extends DeviceCommand {
  const StopDriveCommand();

  @override
  String get command => 'STOP_DRIVE';
}

/// Set alert volume command
class SetVolumeCommand extends DeviceCommand {
  final int volume;

  const SetVolumeCommand(this.volume);

  @override
  String get command => 'SET_VOLUME';

  @override
  Map<String, dynamic> get params => {'value': volume};
}

/// Set language command
class SetLanguageCommand extends DeviceCommand {
  final String languageCode;

  const SetLanguageCommand(this.languageCode);

  @override
  String get command => 'SET_LANGUAGE';

  @override
  Map<String, dynamic> get params => {'value': languageCode};
}

/// Request device info command
class GetDeviceInfoCommand extends DeviceCommand {
  const GetDeviceInfoCommand();

  @override
  String get command => 'GET_INFO';
}

/// Trigger test alert command (for testing)
class TestAlertCommand extends DeviceCommand {
  const TestAlertCommand();

  @override
  String get command => 'TEST_ALERT';
}
