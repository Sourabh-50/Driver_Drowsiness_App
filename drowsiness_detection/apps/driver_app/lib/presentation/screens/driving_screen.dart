import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/entities/driver_state.dart';
import '../widgets/status_indicator.dart';

/// Active driving screen - shown when drive is in progress
/// Maximum visibility for status, minimal distractions
class DrivingScreen extends ConsumerStatefulWidget {
  const DrivingScreen({super.key});

  @override
  ConsumerState<DrivingScreen> createState() => _DrivingScreenState();
}

class _DrivingScreenState extends ConsumerState<DrivingScreen> {
  // Demo state - replace with actual provider
  DriverStatus _status = DriverStatus.safe;
  int _alertCount = 0;
  Duration _duration = Duration.zero;

  @override
  void initState() {
    super.initState();
    // Start drive timer
    _startTimer();
    
    // Demo: Simulate status changes for testing
    _simulateStatusChanges();
  }

  void _startTimer() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        setState(() {
          _duration += const Duration(seconds: 1);
        });
        return true;
      }
      return false;
    });
  }

  void _simulateStatusChanges() {
    // This is just for demo - remove in production
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted) {
        setState(() {
          _status = DriverStatus.warning;
          _alertCount++;
        });
        
        Future.delayed(const Duration(seconds: 5), () {
          if (mounted) {
            setState(() {
              _status = DriverStatus.safe;
            });
          }
        });
      }
    });
  }

  void _stopDrive() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('End Drive?'),
        content: const Text('Are you sure you want to end this drive?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.goNamed('home');
            },
            style: FilledButton.styleFrom(
              backgroundColor: AppTheme.dangerRed,
            ),
            child: const Text('End Drive'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              _getBackgroundColor().withOpacity(0.15),
              AppTheme.darkBg,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                // Top bar with timer
                _buildTopBar(),

                const Spacer(flex: 2),

                // Main status indicator (LARGE)
                StatusIndicator(
                  status: _status,
                  size: 280,
                ),

                const SizedBox(height: 24),

                // Status message
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Text(
                    _getStatusMessage(),
                    key: ValueKey(_status),
                    style: AppTheme.headlineLarge.copyWith(
                      color: _getBackgroundColor(),
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                const Spacer(flex: 2),

                // Alert counter
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.darkCard,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,
                        color: AppTheme.warningAmber,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '$_alertCount alerts this drive',
                        style: AppTheme.titleMedium,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Stop button
                SizedBox(
                  width: double.infinity,
                  height: 64,
                  child: FilledButton.icon(
                    onPressed: _stopDrive,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppTheme.dangerRed,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: const Icon(Icons.stop_rounded, size: 28),
                    label: Text(
                      'END DRIVE',
                      style: AppTheme.titleLarge.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    final hours = _duration.inHours;
    final minutes = _duration.inMinutes.remainder(60);
    final seconds = _duration.inSeconds.remainder(60);
    final timeString = hours > 0
        ? '${hours}h ${minutes}m ${seconds}s'
        : '${minutes}m ${seconds}s';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Live indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.dangerRed.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.dangerRed,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'LIVE',
                  style: AppTheme.labelLarge.copyWith(
                    color: AppTheme.dangerRed,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Timer
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.darkCard,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.timer_outlined,
                  size: 20,
                  color: AppTheme.textSecondaryDark,
                ),
                const SizedBox(width: 8),
                Text(
                  timeString,
                  style: AppTheme.titleMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getBackgroundColor() {
    switch (_status) {
      case DriverStatus.safe:
        return AppTheme.safeGreen;
      case DriverStatus.warning:
        return AppTheme.warningAmber;
      case DriverStatus.drowsy:
        return AppTheme.dangerRed;
      case DriverStatus.unknown:
        return Colors.grey;
    }
  }

  String _getStatusMessage() {
    switch (_status) {
      case DriverStatus.safe:
        return 'Drive Safely! 🚗';
      case DriverStatus.warning:
        return 'Stay Alert! ⚠️';
      case DriverStatus.drowsy:
        return 'PULL OVER NOW! 🛑';
      case DriverStatus.unknown:
        return 'Connecting...';
    }
  }
}
