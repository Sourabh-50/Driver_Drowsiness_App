import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';

/// Detailed Report Screen with trip history and recommendations
class DetailedReportScreen extends ConsumerWidget {
  const DetailedReportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Detailed Report',
              style: AppTheme.titleLarge.copyWith(color: Colors.white),
            ),
            Text(
              'Daily Analytics',
              style: AppTheme.bodySmall.copyWith(color: AppTheme.textSecondaryDark),
            ),
          ],
        ),
        actions: [
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.picture_as_pdf, size: 18, color: AppTheme.textSecondaryDark),
            label: Text('Export PDF', style: AppTheme.labelSmall.copyWith(color: AppTheme.textSecondaryDark)),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.white.withOpacity(0.2)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusSmall)),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.share, size: 18, color: AppTheme.textSecondaryDark),
            label: Text('Share', style: AppTheme.labelSmall.copyWith(color: AppTheme.textSecondaryDark)),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.white.withOpacity(0.2)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusSmall)),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            
            // Performance Summary
            _buildPerformanceSummary(),
            
            const SizedBox(height: 24),
            
            // Trip History
            _buildTripHistory(),
            
            const SizedBox(height: 24),
            
            // Alert Timeline
            _buildAlertTimeline(),
            
            const SizedBox(height: 24),
            
            // Recommendations
            _buildRecommendations(),
            
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceSummary() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Performance Summary',
            style: AppTheme.titleMedium.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppTheme.primaryTeal.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '4',
                      style: AppTheme.headlineLarge.copyWith(
                        color: AppTheme.primaryTeal,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Total Trips',
                      style: AppTheme.labelSmall.copyWith(
                        color: AppTheme.primaryTeal,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppTheme.dangerRed.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '89%',
                      style: AppTheme.headlineMedium.copyWith(
                        color: AppTheme.dangerRed,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Avg Score',
                      style: AppTheme.labelSmall.copyWith(
                        color: AppTheme.dangerRed,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTripHistory() {
    final trips = [
      {'from': 'Home', 'to': 'Office', 'time': '8:00 AM - 9:00 AM', 'alerts': 0, 'score': 92},
      {'from': 'Office', 'to': 'Lunch', 'time': '12:00 PM - 12:30 PM', 'alerts': 2, 'score': 98},
      {'from': 'Lunch', 'to': 'Office', 'time': '1:00 PM - 1:20 PM', 'alerts': 1, 'score': 88},
      {'from': 'Office', 'to': 'Home', 'time': '6:00 PM - 7:00 PM', 'alerts': 0, 'score': 76},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Trip History',
          style: AppTheme.titleMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        ...trips.map((trip) => Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.darkCard,
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${trip['from']} → ${trip['to']}',
                      style: AppTheme.bodyMedium.copyWith(color: Colors.white),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 12, color: AppTheme.textSecondaryDark),
                        const SizedBox(width: 4),
                        Text(
                          trip['time'] as String,
                          style: AppTheme.labelSmall.copyWith(color: AppTheme.textSecondaryDark),
                        ),
                        const SizedBox(width: 12),
                        const Icon(Icons.warning_amber, size: 12, color: AppTheme.textSecondaryDark),
                        const SizedBox(width: 4),
                        Text(
                          '${trip['alerts']} Alerts',
                          style: AppTheme.labelSmall.copyWith(color: AppTheme.textSecondaryDark),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getScoreColor(trip['score'] as int).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                ),
                child: Text(
                  '${trip['score']}%',
                  style: AppTheme.labelLarge.copyWith(
                    color: _getScoreColor(trip['score'] as int),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Color _getScoreColor(int score) {
    if (score >= 90) return AppTheme.primaryTeal;
    if (score >= 80) return AppTheme.warningAmber;
    return AppTheme.dangerRed;
  }

  Widget _buildAlertTimeline() {
    final alerts = [
      {'type': 'Phone Usage', 'time': '08:15 AM', 'duration': '3s', 'icon': Icons.phone_android},
      {'type': 'Drowsiness', 'time': '08:30 AM', 'duration': '5s', 'icon': Icons.remove_red_eye},
      {'type': 'Distraction', 'time': '03:00 PM', 'duration': '2s', 'icon': Icons.visibility_off},
      {'type': 'Phone Usage', 'time': '03:30 PM', 'duration': '4s', 'icon': Icons.phone_android},
      {'type': 'Distraction', 'time': '07:00 PM', 'duration': '3s', 'icon': Icons.visibility_off},
      {'type': 'Drowsiness', 'time': '07:30 PM', 'duration': '10s', 'icon': Icons.remove_red_eye},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Alert Timeline',
          style: AppTheme.titleMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        ...alerts.map((alert) => Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppTheme.darkCard,
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          ),
          child: Row(
            children: [
              Icon(alert['icon'] as IconData, color: AppTheme.accentOrange, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  alert['type'] as String,
                  style: AppTheme.bodyMedium.copyWith(color: Colors.white),
                ),
              ),
              Text(
                alert['duration'] as String,
                style: AppTheme.labelSmall.copyWith(color: AppTheme.accentOrange),
              ),
              const SizedBox(width: 12),
              Text(
                alert['time'] as String,
                style: AppTheme.labelSmall.copyWith(color: AppTheme.textSecondaryDark),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildRecommendations() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primaryTeal.withOpacity(0.15),
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        border: Border.all(color: AppTheme.primaryTeal.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb, color: AppTheme.primaryTeal, size: 20),
              const SizedBox(width: 8),
              Text(
                'Keep up the good work!',
                style: AppTheme.titleSmall.copyWith(
                  color: AppTheme.primaryTeal,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildRecommendationItem('Reduce phone usage while driving'),
          _buildRecommendationItem('Take breaks every 2 hours on long trips'),
          _buildRecommendationItem('Maintain consistent speed on highways'),
        ],
      ),
    );
  }

  Widget _buildRecommendationItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          const Text('•', style: TextStyle(color: AppTheme.primaryTeal, fontSize: 16)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: AppTheme.bodySmall.copyWith(color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }
}
