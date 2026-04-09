import 'dart:async';
import 'dart:ui';

import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Background service for receiving and processing alerts even when app is minimized
/// This is CRITICAL for driver safety - alerts must NEVER be missed
class BackgroundService {
  static final FlutterBackgroundService _service = FlutterBackgroundService();
  static final FlutterLocalNotificationsPlugin _notifications = 
      FlutterLocalNotificationsPlugin();

  /// Initialize the background service
  static Future<void> initialize() async {
    // Initialize notifications
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _notifications.initialize(initSettings);

    // Configure background service
    await _service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: _onStart,
        autoStart: false,
        isForegroundMode: true,
        notificationChannelId: 'drowsy_guard_channel',
        initialNotificationTitle: 'DrowsyGuard Active',
        initialNotificationContent: 'Monitoring driver safety...',
        foregroundServiceNotificationId: 888,
      ),
      iosConfiguration: IosConfiguration(
        autoStart: false,
        onForeground: _onStart,
        onBackground: _onIosBackground,
      ),
    );
  }

  /// Start the background service (called when drive starts)
  static Future<void> startService() async {
    await _service.startService();
  }

  /// Stop the background service (called when drive ends)
  static Future<void> stopService() async {
    _service.invoke('stop');
  }

  /// Check if service is running
  static Future<bool> isRunning() async {
    return await _service.isRunning();
  }

  /// Main background service entry point
  @pragma('vm:entry-point')
  static Future<void> _onStart(ServiceInstance service) async {
    DartPluginRegistrant.ensureInitialized();

    if (service is AndroidServiceInstance) {
      service.on('setAsForeground').listen((event) {
        service.setAsForegroundService();
      });

      service.on('setAsBackground').listen((event) {
        service.setAsBackgroundService();
      });
    }

    service.on('stop').listen((event) {
      service.stopSelf();
    });

    // Listen for alerts from device via shared preferences or event channel
    service.on('alert').listen((event) async {
      if (event != null) {
        await _showAlertNotification(
          type: event['type'] as String,
          severity: event['severity'] as String,
        );
      }
    });

    // Keep service alive
    Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (service is AndroidServiceInstance) {
        if (await service.isForegroundService()) {
          service.setForegroundNotificationInfo(
            title: 'DrowsyGuard Active',
            content: 'Drive in progress - Monitoring safety',
          );
        }
      }
      
      // Send status update to UI
      service.invoke('status', {'running': true});
    });
  }

  /// iOS background handler
  @pragma('vm:entry-point')
  static Future<bool> _onIosBackground(ServiceInstance service) async {
    return true;
  }

  /// Show high-priority alert notification
  static Future<void> _showAlertNotification({
    required String type,
    required String severity,
  }) async {
    final isCritical = severity == 'HIGH' || severity == 'CRITICAL';
    
    final androidDetails = AndroidNotificationDetails(
      'drowsy_guard_alerts',
      'Driver Alerts',
      channelDescription: 'Critical driver safety alerts',
      importance: Importance.max,
      priority: Priority.max,
      category: AndroidNotificationCategory.alarm,
      fullScreenIntent: isCritical,
      playSound: true,
      enableVibration: true,
      vibrationPattern: isCritical 
          ? Int64List.fromList([0, 500, 200, 500, 200, 500])
          : Int64List.fromList([0, 300, 100, 300]),
    );
    
    final iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      interruptionLevel: isCritical 
          ? InterruptionLevel.critical 
          : InterruptionLevel.timeSensitive,
    );
    
    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
    
    String title;
    String body;
    
    switch (type) {
      case 'DROWSY':
        title = '⚠️ DROWSINESS DETECTED';
        body = 'Please take a break or stop the vehicle safely!';
        break;
      case 'YAWN':
        title = '😮 Yawning Detected';
        body = 'You may be getting tired. Consider taking a break.';
        break;
      case 'DISTRACTED':
        title = '👀 Distraction Detected';
        body = 'Please keep your eyes on the road!';
        break;
      case 'PHONE_USE':
        title = '📱 Phone Usage Detected';
        body = 'Put down your phone and focus on driving!';
        break;
      default:
        title = '⚠️ Alert';
        body = 'Driver alert detected';
    }
    
    await _notifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      details,
    );
  }
}
