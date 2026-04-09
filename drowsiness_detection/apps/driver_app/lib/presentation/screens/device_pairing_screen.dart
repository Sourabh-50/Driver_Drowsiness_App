import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';

/// Device pairing screen - scan and connect to DrowsyGuard hardware
class DevicePairingScreen extends ConsumerStatefulWidget {
  const DevicePairingScreen({super.key});

  @override
  ConsumerState<DevicePairingScreen> createState() => _DevicePairingScreenState();
}

class _DevicePairingScreenState extends ConsumerState<DevicePairingScreen>
    with SingleTickerProviderStateMixin {
  bool _isScanning = false;
  List<_DemoDevice> _devices = [];
  String? _connectingDeviceId;
  late AnimationController _scanAnimationController;

  @override
  void initState() {
    super.initState();
    _scanAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _scanAnimationController.dispose();
    super.dispose();
  }

  Future<void> _startScan() async {
    setState(() {
      _isScanning = true;
      _devices = [];
    });

    // Simulate BLE scan
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      setState(() {
        _devices = [
          _DemoDevice('DrowsyGuard-001', 'DC:A6:32:XX:XX:01', -45),
          _DemoDevice('DrowsyGuard-002', 'DC:A6:32:XX:XX:02', -67),
        ];
        _isScanning = false;
      });
    }
  }

  Future<void> _connectToDevice(_DemoDevice device) async {
    setState(() => _connectingDeviceId = device.id);

    // Simulate connection
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      // Show success and navigate
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Connected to ${device.name}'),
          backgroundColor: AppTheme.safeGreen,
        ),
      );
      context.goNamed('home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Connect Device'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Illustration
            Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.primaryBlue.withOpacity(0.1),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (_isScanning)
                    AnimatedBuilder(
                      animation: _scanAnimationController,
                      builder: (context, child) {
                        return Container(
                          width: 120 + (40 * _scanAnimationController.value),
                          height: 120 + (40 * _scanAnimationController.value),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppTheme.primaryBlue.withOpacity(
                                1 - _scanAnimationController.value,
                              ),
                              width: 2,
                            ),
                          ),
                        );
                      },
                    ),
                  Icon(
                    Icons.bluetooth_searching,
                    size: 60,
                    color: _isScanning
                        ? AppTheme.primaryBlue
                        : AppTheme.textSecondaryDark,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            Text(
              _isScanning
                  ? 'Scanning for devices...'
                  : _devices.isEmpty
                      ? 'Tap below to find your DrowsyGuard device'
                      : 'Select your device',
              style: AppTheme.titleLarge,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            Text(
              'Make sure your device is powered on and nearby',
              style: AppTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 32),

            // Device list
            Expanded(
              child: _devices.isEmpty
                  ? const SizedBox()
                  : ListView.builder(
                      itemCount: _devices.length,
                      itemBuilder: (context, index) {
                        final device = _devices[index];
                        final isConnecting = _connectingDeviceId == device.id;

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(16),
                            leading: Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: AppTheme.primaryBlue.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.devices,
                                color: AppTheme.primaryBlue,
                              ),
                            ),
                            title: Text(
                              device.name,
                              style: AppTheme.titleMedium,
                            ),
                            subtitle: Row(
                              children: [
                                Icon(
                                  _getSignalIcon(device.rssi),
                                  size: 16,
                                  color: _getSignalColor(device.rssi),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _getSignalText(device.rssi),
                                  style: AppTheme.bodyMedium,
                                ),
                              ],
                            ),
                            trailing: isConnecting
                                ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.chevron_right),
                            onTap: isConnecting
                                ? null
                                : () => _connectToDevice(device),
                          ),
                        );
                      },
                    ),
            ),

            // Scan button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: FilledButton.icon(
                onPressed: _isScanning ? null : _startScan,
                icon: _isScanning
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.bluetooth_searching),
                label: Text(_isScanning ? 'Scanning...' : 'Scan for Devices'),
              ),
            ),

            const SizedBox(height: 16),

            // Skip button
            TextButton(
              onPressed: () => context.goNamed('home'),
              child: const Text('Skip for now'),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getSignalIcon(int rssi) {
    if (rssi > -50) return Icons.signal_cellular_4_bar;
    if (rssi > -70) return Icons.signal_cellular_alt;
    return Icons.signal_cellular_alt_1_bar;
  }

  Color _getSignalColor(int rssi) {
    if (rssi > -50) return AppTheme.safeGreen;
    if (rssi > -70) return AppTheme.warningAmber;
    return AppTheme.dangerRed;
  }

  String _getSignalText(int rssi) {
    if (rssi > -50) return 'Excellent signal';
    if (rssi > -70) return 'Good signal';
    return 'Weak signal';
  }
}

class _DemoDevice {
  final String name;
  final String id;
  final int rssi;

  _DemoDevice(this.name, this.id, this.rssi);
}
