import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_model.freezed.dart';
part 'device_model.g.dart';

/// Device status
enum DeviceStatus {
  offline,
  online,
  driving,
  error,
}

/// Hardware device model
@freezed
class DeviceModel with _$DeviceModel {
  const factory DeviceModel({
    required String id,
    required String serialNumber,
    String? pairedUserId,
    String? firmwareVersion,
    @Default(DeviceStatus.offline) DeviceStatus status,
    DateTime? lastSeenAt,
    DateTime? registeredAt,
    @Default({}) Map<String, dynamic> metadata,
  }) = _DeviceModel;

  factory DeviceModel.fromJson(Map<String, dynamic> json) => _$DeviceModelFromJson(json);
}
