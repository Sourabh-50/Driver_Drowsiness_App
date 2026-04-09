import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';

/// Trips Screen - List of trips and recent locations
class TripsScreen extends ConsumerWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Trip',
              style: AppTheme.titleLarge.copyWith(color: Colors.white),
            ),
            Text(
              'GPS tracking',
              style: AppTheme.bodySmall.copyWith(color: AppTheme.textSecondaryDark),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            
            // Current Speed
            _buildSpeedCard(),
            
            const SizedBox(height: 24),
            
            // Recent Locations
            _buildRecentLocations(),
            
            const SizedBox(height: 24),
            
            // Trip Stats
            _buildTripStats(),
            
            const SizedBox(height: 24),
            
            // Alerts Over Time
            _buildAlertsOverTime(),
            
            const SizedBox(height: 24),
            
            // Quick Actions
            _buildQuickActions(),
            
            const SizedBox(height: 24),
            
            // Recent Alerts
            _buildRecentAlerts(),
            
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSpeedCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '65',
                        style: AppTheme.displayLarge.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8, left: 4),
                        child: Text(
                          'km/h',
                          style: AppTheme.bodyMedium.copyWith(
                            color: AppTheme.textSecondaryDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Limit: 80 km/h',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.textSecondaryDark,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryTeal.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.timer, size: 16, color: AppTheme.primaryTeal),
                    const SizedBox(width: 4),
                    Text(
                      '6 hrs 2 min',
                      style: AppTheme.labelMedium.copyWith(
                        color: AppTheme.primaryTeal,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Speed indicator bar
          Container(
            height: 8,
            decoration: BoxDecoration(
              color: AppTheme.darkCardAlt,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 65,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: AppTheme.tealGradient,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const Expanded(flex: 35, child: SizedBox()),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              'Fastest',
              style: AppTheme.labelSmall.copyWith(
                color: AppTheme.textSecondaryDark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentLocations() {
    final locations = [
      {'name': 'Sunset Terminal Hub', 'time': 'Today'},
      {'name': 'Mumbai Beat Area', 'time': 'Today at 11:30 AM'},
      {'name': 'Chennai Industrial Area', 'time': 'Today at 03:30 PM'},
      {'name': 'Mumbai Depot', 'time': 'Now'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Locations',
          style: AppTheme.titleMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        ...locations.asMap().entries.map((entry) {
          final index = entry.key;
          final location = entry.value;
          final isLast = index == locations.length - 1;
          
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isLast ? AppTheme.primaryTeal : AppTheme.accentOrange,
                    ),
                  ),
                  if (!isLast)
                    Container(
                      width: 2,
                      height: 40,
                      color: AppTheme.darkCardAlt,
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        location['name']!,
                        style: AppTheme.bodyMedium.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        location['time']!,
                        style: AppTheme.labelSmall.copyWith(
                          color: AppTheme.textSecondaryDark,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildTripStats() {
    return Row(
      children: [
        _buildStatItem('Driving Hours', '1h 23m', Icons.access_time),
        const SizedBox(width: 12),
        _buildStatItem('Break', '3 h', Icons.coffee),
      ],
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.darkCard,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTheme.labelSmall.copyWith(
                color: AppTheme.textSecondaryDark,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(icon, size: 20, color: AppTheme.primaryTeal),
                const SizedBox(width: 8),
                Text(
                  value,
                  style: AppTheme.titleMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertsOverTime() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Alerts Over Time',
          style: AppTheme.titleMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          height: 100,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.darkCard,
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          ),
          child: CustomPaint(
            size: const Size(double.infinity, 68),
            painter: _AlertsChartPainter(),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildLegendItem('Drowsiness', AppTheme.dangerRed, '2'),
            _buildLegendItem('Distraction', AppTheme.warningAmber, '2'),
            _buildLegendItem('Phone Use', AppTheme.accentOrange, '2'),
          ],
        ),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color, String count) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          '$label $count',
          style: AppTheme.labelSmall.copyWith(
            color: AppTheme.textSecondaryDark,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: AppTheme.titleMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildActionButton(Icons.share_location, 'Share Location'),
            const SizedBox(width: 8),
            _buildActionButton(Icons.warning_amber, 'Mark Hazard'),
            const SizedBox(width: 8),
            _buildActionButton(Icons.local_gas_station, 'Find Rest Stop'),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppTheme.darkCard,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppTheme.primaryTeal, size: 24),
            const SizedBox(height: 8),
            Text(
              label,
              style: AppTheme.labelSmall.copyWith(
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentAlerts() {
    final alerts = [
      {'type': 'Drowsy Detected', 'time': 'Today at 14:23', 'icon': Icons.remove_red_eye},
      {'type': 'Phone Detected', 'time': 'Today at 14:23', 'icon': Icons.phone_android},
      {'type': 'Distracted Detected', 'time': 'Today at 14:23', 'icon': Icons.visibility_off},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Alerts',
              style: AppTheme.titleMedium.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'View All',
                style: AppTheme.bodySmall.copyWith(
                  color: AppTheme.primaryTeal,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...alerts.map((alert) => Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.darkCard,
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          ),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.dangerRed,
                ),
              ),
              const SizedBox(width: 12),
              Icon(alert['icon'] as IconData, color: AppTheme.dangerRed, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      alert['type'] as String,
                      style: AppTheme.bodyMedium.copyWith(color: Colors.white),
                    ),
                    Text(
                      alert['time'] as String,
                      style: AppTheme.labelSmall.copyWith(color: AppTheme.textSecondaryDark),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }
}

class _AlertsChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.accentOrange
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw a simple line chart
    final path = Path();
    final points = [0.2, 0.4, 0.3, 0.6, 0.5, 0.7, 0.4, 0.8];
    
    for (var i = 0; i < points.length; i++) {
      final x = (size.width / (points.length - 1)) * i;
      final y = size.height - (size.height * points[i]);
      
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    
    canvas.drawPath(path, paint);

    // Draw dots
    final dotPaint = Paint()
      ..color = AppTheme.accentOrange
      ..style = PaintingStyle.fill;

    for (var i = 0; i < points.length; i++) {
      final x = (size.width / (points.length - 1)) * i;
      final y = size.height - (size.height * points[i]);
      canvas.drawCircle(Offset(x, y), 3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
