import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_blue_plus/flutter_blue_plus.dart';

import 'device_commands.dart';
import 'device_events.dart';
import 'device_connection_state.dart';

/// DrowsyGuard BLE Device Service
/// Handles all communication with the hardware device
class BleDeviceService {
  // DrowsyGuard service and characteristic UUIDs
  static const String _serviceUuid = '0000FFF0-0000-1000-8000-00805F9B34FB';
  static const String _commandCharUuid = '0000FFF1-0000-1000-8000-00805F9B34FB';
  static const String _eventCharUuid = '0000FFF2-0000-1000-8000-00805F9B34FB';
  static const String _statusCharUuid = '0000FFF3-0000-1000-8000-00805F9B34FB';

  BluetoothDevice? _connectedDevice;
  BluetoothCharacteristic? _commandChar;
  BluetoothCharacteristic? _eventChar;
  BluetoothCharacteristic? _statusChar;
  StreamSubscription? _eventSubscription;

  final _connectionStateController = StreamController<DeviceConnectionState>.broadcast();
  final _eventController = StreamController<DeviceEvent>.broadcast();
  final _statusController = StreamController<DeviceStatusUpdate>.broadcast();

  /// Stream of connection state changes
  Stream<DeviceConnectionState> get connectionState => _connectionStateController.stream;

  /// Stream of device events (alerts, etc.)
  Stream<DeviceEvent> get events => _eventController.stream;

  /// Stream of device status updates
  Stream<DeviceStatusUpdate> get status => _statusController.stream;

  /// Currently connected device
  BluetoothDevice? get connectedDevice => _connectedDevice;

  /// Check if Bluetooth is available
  Future<bool> isBluetoothAvailable() async {
    return await FlutterBluePlus.isSupported;
  }

  /// Check Bluetooth state
  Future<BluetoothAdapterState> getBluetoothState() async {
    return await FlutterBluePlus.adapterState.first;
  }

  /// Scan for DrowsyGuard devices
  Stream<List<ScanResult>> scanForDevices({Duration timeout = const Duration(seconds: 10)}) {
    // Start scanning for devices with our service UUID
    FlutterBluePlus.startScan(
      timeout: timeout,
      withServices: [Guid(_serviceUuid)],
    );

    return FlutterBluePlus.scanResults;
  }

  /// Stop scanning
  Future<void> stopScan() async {
    await FlutterBluePlus.stopScan();
  }

  /// Connect to a device
  Future<bool> connect(BluetoothDevice device) async {
    try {
      _connectionStateController.add(DeviceConnectionState.connecting);

      await device.connect(timeout: const Duration(seconds: 15));
      _connectedDevice = device;

      // Discover services
      final services = await device.discoverServices();
      
      // Find our service
      final service = services.firstWhere(
        (s) => s.uuid.toString().toUpperCase() == _serviceUuid,
        orElse: () => throw Exception('DrowsyGuard service not found'),
      );

      // Find characteristics
      for (final char in service.characteristics) {
        final uuid = char.uuid.toString().toUpperCase();
        if (uuid == _commandCharUuid) {
          _commandChar = char;
        } else if (uuid == _eventCharUuid) {
          _eventChar = char;
        } else if (uuid == _statusCharUuid) {
          _statusChar = char;
        }
      }

      // Subscribe to event notifications
      if (_eventChar != null) {
        await _eventChar!.setNotifyValue(true);
        _eventSubscription = _eventChar!.value.listen(_handleEventData);
      }

      // Subscribe to status notifications
      if (_statusChar != null) {
        await _statusChar!.setNotifyValue(true);
        _statusChar!.value.listen(_handleStatusData);
      }

      _connectionStateController.add(DeviceConnectionState.connected);
      return true;
    } catch (e) {
      _connectionStateController.add(DeviceConnectionState.error);
      return false;
    }
  }

  /// Disconnect from device
  Future<void> disconnect() async {
    await _eventSubscription?.cancel();
    await _connectedDevice?.disconnect();
    _connectedDevice = null;
    _commandChar = null;
    _eventChar = null;
    _statusChar = null;
    _connectionStateController.add(DeviceConnectionState.disconnected);
  }

  /// Send a command to the device
  Future<bool> sendCommand(DeviceCommand command) async {
    if (_commandChar == null) return false;

    try {
      final data = utf8.encode(command.toJson());
      await _commandChar!.write(data);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Start drive monitoring
  Future<bool> startDrive() async {
    return await sendCommand(const StartDriveCommand());
  }

  /// Stop drive monitoring
  Future<bool> stopDrive() async {
    return await sendCommand(const StopDriveCommand());
  }

  /// Set alert volume (0-100)
  Future<bool> setVolume(int volume) async {
    return await sendCommand(SetVolumeCommand(volume.clamp(0, 100)));
  }

  /// Set language
  Future<bool> setLanguage(String languageCode) async {
    return await sendCommand(SetLanguageCommand(languageCode));
  }

  /// Handle incoming event data
  void _handleEventData(List<int> data) {
    try {
      final json = utf8.decode(Uint8List.fromList(data));
      final event = DeviceEvent.fromJson(json);
      _eventController.add(event);
    } catch (e) {
      // Invalid data, ignore
    }
  }

  /// Handle incoming status data
  void _handleStatusData(List<int> data) {
    try {
      final json = utf8.decode(Uint8List.fromList(data));
      final status = DeviceStatusUpdate.fromJson(json);
      _statusController.add(status);
    } catch (e) {
      // Invalid data, ignore
    }
  }

  /// Dispose resources
  void dispose() {
    _eventSubscription?.cancel();
    _connectionStateController.close();
    _eventController.close();
    _statusController.close();
  }
}
