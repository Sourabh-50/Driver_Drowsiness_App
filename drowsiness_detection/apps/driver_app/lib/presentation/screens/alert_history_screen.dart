import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/entities/alert.dart';

/// Alert history screen - simple list of past alerts
class AlertHistoryScreen extends ConsumerWidget {
  const AlertHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Demo data - replace with actual provider
    final alerts = _getDemoAlerts();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alert History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // TODO: Add filter modal
            },
          ),
        ],
      ),
      body: alerts.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: alerts.length,
              itemBuilder: (context, index) {
                final alert = alerts[index];
                return _AlertCard(alert: alert);
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 80,
            color: AppTheme.safeGreen.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No alerts yet!',
            style: AppTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Keep driving safely',
            style: AppTheme.bodyLarge.copyWith(
              color: AppTheme.textSecondaryDark,
            ),
          ),
        ],
      ),
    );
  }

  List<Alert> _getDemoAlerts() {
    final now = DateTime.now();
    return [
      Alert(
        id: '1',
        type: AlertType.yawn,
        severity: AlertSeverity.low,
        timestamp: now.subtract(const Duration(hours: 1)),
        tripId: 'trip1',
        confidence: 0.85,
      ),
      Alert(
        id: '2',
        type: AlertType.drowsy,
        severity: AlertSeverity.high,
        timestamp: now.subtract(const Duration(hours: 2)),
        tripId: 'trip1',
        confidence: 0.92,
      ),
      Alert(
        id: '3',
        type: AlertType.distracted,
        severity: AlertSeverity.medium,
        timestamp: now.subtract(const Duration(hours: 3)),
        tripId: 'trip2',
        confidence: 0.78,
      ),
      Alert(
        id: '4',
        type: AlertType.phoneUse,
        severity: AlertSeverity.high,
        timestamp: now.subtract(const Duration(days: 1)),
        tripId: 'trip3',
        confidence: 0.95,
      ),
    ];
  }
}

class _AlertCard extends StatelessWidget {
  final Alert alert;

  const _AlertCard({required this.alert});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _getSeverityColor().withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Alert icon
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: _getSeverityColor().withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  alert.type.emoji,
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),
            const SizedBox(width: 16),

            // Alert details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    alert.type.displayName,
                    style: AppTheme.titleMedium.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _SeverityBadge(severity: alert.severity),
                      const SizedBox(width: 8),
                      Text(
                        _formatTime(alert.timestamp),
                        style: AppTheme.bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Confidence
            if (alert.confidence != null)
              Column(
                children: [
                  Text(
                    '${(alert.confidence! * 100).round()}%',
                    style: AppTheme.titleMedium.copyWith(
                      color: _getSeverityColor(),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'confidence',
                    style: AppTheme.bodyMedium.copyWith(
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Color _getSeverityColor() {
    switch (alert.severity) {
      case AlertSeverity.low:
        return Colors.grey;
      case AlertSeverity.medium:
        return AppTheme.warningAmber;
      case AlertSeverity.high:
        return AppTheme.dangerRed;
      case AlertSeverity.critical:
        return AppTheme.criticalRed;
    }
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);

    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else {
      return '${diff.inDays}d ago';
    }
  }
}

class _SeverityBadge extends StatelessWidget {
  final AlertSeverity severity;

  const _SeverityBadge({required this.severity});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: _getColor().withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        severity.displayName.toUpperCase(),
        style: AppTheme.labelLarge.copyWith(
          color: _getColor(),
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Color _getColor() {
    switch (severity) {
      case AlertSeverity.low:
        return Colors.grey;
      case AlertSeverity.medium:
        return AppTheme.warningAmber;
      case AlertSeverity.high:
        return AppTheme.dangerRed;
      case AlertSeverity.critical:
        return AppTheme.criticalRed;
    }
  }
}
