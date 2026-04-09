import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';

/// Trip summary screen
class TripSummaryScreen extends ConsumerWidget {
  final String tripId;

  const TripSummaryScreen({super.key, required this.tripId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip Summary'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Safety Score Card
            _buildScoreCard(),
            const SizedBox(height: 24),

            // Trip Stats
            _buildStatsRow(),
            const SizedBox(height: 24),

            // Alert Breakdown
            _buildAlertBreakdown(),
            const SizedBox(height: 24),

            // Timeline
            _buildTimeline(),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppTheme.safeGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.safeGreen.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Safety Score',
            style: AppTheme.titleMedium.copyWith(
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '92',
            style: AppTheme.displayLarge.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Great driving! Keep it up! 🎉',
            style: AppTheme.bodyLarge.copyWith(
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(child: _buildStatCard('Duration', '2h 15m', Icons.timer)),
        const SizedBox(width: 12),
        Expanded(child: _buildStatCard('Alerts', '3', Icons.warning_amber)),
        const SizedBox(width: 12),
        Expanded(child: _buildStatCard('Distance', '45 km', Icons.route)),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, size: 24, color: AppTheme.textSecondaryDark),
          const SizedBox(height: 8),
          Text(
            value,
            style: AppTheme.headlineMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildAlertBreakdown() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Alert Breakdown', style: AppTheme.titleLarge),
          const SizedBox(height: 16),
          _buildAlertRow('🥱 Yawning', 2, AppTheme.warningAmber),
          const SizedBox(height: 12),
          _buildAlertRow('😴 Drowsiness', 1, AppTheme.dangerRed),
          const SizedBox(height: 12),
          _buildAlertRow('👀 Distraction', 0, Colors.grey),
        ],
      ),
    );
  }

  Widget _buildAlertRow(String label, int count, Color color) {
    return Row(
      children: [
        Expanded(
          child: Text(label, style: AppTheme.titleMedium),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            count.toString(),
            style: AppTheme.titleMedium.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeline() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Trip Timeline', style: AppTheme.titleLarge),
          const SizedBox(height: 16),
          _buildTimelineItem('Trip Started', '2:00 PM', AppTheme.safeGreen),
          _buildTimelineItem('Yawn detected', '2:45 PM', AppTheme.warningAmber),
          _buildTimelineItem('Yawn detected', '3:10 PM', AppTheme.warningAmber),
          _buildTimelineItem('Drowsiness alert', '3:45 PM', AppTheme.dangerRed),
          _buildTimelineItem('Trip Ended', '4:15 PM', AppTheme.primaryBlue, isLast: true),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(String event, String time, Color color, {bool isLast = false}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: color.withOpacity(0.3),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(event, style: AppTheme.titleMedium),
                  Text(
                    time,
                    style: AppTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
