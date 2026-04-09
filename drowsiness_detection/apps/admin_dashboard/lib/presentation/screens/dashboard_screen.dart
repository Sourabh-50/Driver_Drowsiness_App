import 'package:flutter/material.dart';

import '../../core/theme/dashboard_theme.dart';

/// Main dashboard overview screen
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Dashboard',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Fleet overview for today',
                      style: TextStyle(
                        color: DashboardTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    _DateRangeButton(),
                    const SizedBox(width: 12),
                    FilledButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.download),
                      label: const Text('Export'),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Stats cards
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    title: 'Active Drivers',
                    value: '24',
                    change: '+3 from yesterday',
                    icon: Icons.people,
                    color: DashboardTheme.primaryBlue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _StatCard(
                    title: 'Drives Today',
                    value: '48',
                    change: '12 active now',
                    icon: Icons.directions_car,
                    color: DashboardTheme.accentCyan,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _StatCard(
                    title: 'Alerts Today',
                    value: '12',
                    change: '-25% from average',
                    icon: Icons.warning_amber,
                    color: DashboardTheme.warningAmber,
                    isNegative: true,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _StatCard(
                    title: 'Fleet Score',
                    value: '94',
                    change: 'Excellent',
                    icon: Icons.shield,
                    color: DashboardTheme.safeGreen,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Live Status & Recent Alerts
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Live drivers
                Expanded(
                  flex: 2,
                  child: _LiveDriversCard(),
                ),
                const SizedBox(width: 24),
                // Recent alerts
                Expanded(
                  flex: 1,
                  child: _RecentAlertsCard(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DateRangeButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: DashboardTheme.darkCard,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.calendar_today, size: 18),
          const SizedBox(width: 8),
          const Text('Today'),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_drop_down),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String change;
  final IconData icon;
  final Color color;
  final bool isNegative;

  const _StatCard({
    required this.title,
    required this.value,
    required this.change,
    required this.icon,
    required this.color,
    this.isNegative = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: DashboardTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              color: DashboardTheme.textSecondary,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            change,
            style: TextStyle(
              color: isNegative ? DashboardTheme.safeGreen : DashboardTheme.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _LiveDriversCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: DashboardTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Live Driver Status',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: DashboardTheme.safeGreen.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: DashboardTheme.safeGreen,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      'Live',
                      style: TextStyle(
                        color: DashboardTheme.safeGreen,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Driver list
          _DriverRow(name: 'Rahul Sharma', status: 'safe', duration: '2h 15m'),
          _DriverRow(name: 'Amit Kumar', status: 'warning', duration: '1h 45m'),
          _DriverRow(name: 'Vikram Singh', status: 'safe', duration: '3h 20m'),
          _DriverRow(name: 'Suresh Patel', status: 'safe', duration: '0h 35m'),
          _DriverRow(name: 'Rajesh Verma', status: 'idle', duration: '--'),
        ],
      ),
    );
  }
}

class _DriverRow extends StatelessWidget {
  final String name;
  final String status;
  final String duration;

  const _DriverRow({
    required this.name,
    required this.status,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    String statusText;
    
    switch (status) {
      case 'safe':
        statusColor = DashboardTheme.safeGreen;
        statusText = 'Driving Safe';
        break;
      case 'warning':
        statusColor = DashboardTheme.warningAmber;
        statusText = 'Alert Triggered';
        break;
      case 'drowsy':
        statusColor = DashboardTheme.dangerRed;
        statusText = 'Drowsy!';
        break;
      default:
        statusColor = DashboardTheme.textSecondary;
        statusText = 'Not Driving';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: DashboardTheme.primaryBlue.withOpacity(0.2),
            child: Text(
              name[0],
              style: const TextStyle(
                color: DashboardTheme.primaryBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(
                  duration,
                  style: TextStyle(
                    color: DashboardTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: statusColor,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  statusText,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentAlertsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: DashboardTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Alerts',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          _AlertItem(
            type: 'Drowsiness',
            driver: 'Amit Kumar',
            time: '5 min ago',
            severity: 'high',
          ),
          _AlertItem(
            type: 'Yawning',
            driver: 'Rahul Sharma',
            time: '15 min ago',
            severity: 'low',
          ),
          _AlertItem(
            type: 'Distraction',
            driver: 'Suresh Patel',
            time: '1 hour ago',
            severity: 'medium',
          ),
          const SizedBox(height: 12),
          Center(
            child: TextButton(
              onPressed: () {},
              child: const Text('View All Alerts'),
            ),
          ),
        ],
      ),
    );
  }
}

class _AlertItem extends StatelessWidget {
  final String type;
  final String driver;
  final String time;
  final String severity;

  const _AlertItem({
    required this.type,
    required this.driver,
    required this.time,
    required this.severity,
  });

  @override
  Widget build(BuildContext context) {
    Color severityColor;
    switch (severity) {
      case 'high':
        severityColor = DashboardTheme.dangerRed;
        break;
      case 'medium':
        severityColor = DashboardTheme.warningAmber;
        break;
      default:
        severityColor = DashboardTheme.textSecondary;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: severityColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.warning_amber,
              color: severityColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  type,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                Text(
                  driver,
                  style: TextStyle(
                    color: DashboardTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: TextStyle(
              color: DashboardTheme.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
