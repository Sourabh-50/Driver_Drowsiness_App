import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';

/// Analytics Screen with Daily/Weekly/Monthly tabs
class AnalyticsScreen extends ConsumerStatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  ConsumerState<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends ConsumerState<AnalyticsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  final Map<String, Map<String, dynamic>> _data = {
    'Daily': {
      'score': 87,
      'improvement': '+5%',
      'drivingHours': '4.2 h',
      'drivingHoursChange': '+0.5h',
      'alerts': 3,
      'alertsChange': '-2',
      'distance': '127 km',
      'distanceChange': '+15 km',
      'safetyScore': '87%',
      'safetyScoreChange': '+5',
      'drowsiness': 5,
      'phone': 8,
      'distraction': 10,
      'smoking': 2,
    },
    'Weekly': {
      'score': 84,
      'improvement': '+3%',
      'drivingHours': '28.5 h',
      'drivingHoursChange': '+3.2h',
      'alerts': 18,
      'alertsChange': '-7',
      'distance': '856 km',
      'distanceChange': '+156 km',
      'safetyScore': '84%',
      'safetyScoreChange': '+3%',
      'drowsiness': 32,
      'phone': 45,
      'distraction': 28,
      'smoking': 12,
    },
    'Monthly': {
      'score': 81,
      'improvement': '+7%',
      'drivingHours': '118 h',
      'drivingHoursChange': '+12 h',
      'alerts': 67,
      'alertsChange': '-23',
      'distance': '3,420 km',
      'distanceChange': '+492 km',
      'safetyScore': '81%',
      'safetyScoreChange': '+7%',
      'drowsiness': 125,
      'phone': 150,
      'distraction': 95,
      'smoking': 30,
    },
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String get _currentTab => ['Daily', 'Weekly', 'Monthly'][_tabController.index];
  Map<String, dynamic> get _currentData => _data[_currentTab]!;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Analytics',
              style: AppTheme.titleLarge.copyWith(color: Colors.white),
            ),
            Text(
              'Driving Insights',
              style: AppTheme.bodySmall.copyWith(color: AppTheme.textSecondaryDark),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.refresh, color: AppTheme.textSecondaryDark),
          ),
        ],
      ),
      body: Column(
        children: [
          // Tab Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.darkCard,
                borderRadius: BorderRadius.circular(AppTheme.radiusRound),
              ),
              child: TabBar(
                controller: _tabController,
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                indicator: BoxDecoration(
                  color: AppTheme.accentOrange,
                  borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: AppTheme.textSecondaryDark,
                labelStyle: AppTheme.labelLarge,
                tabs: const [
                  Tab(text: 'Daily'),
                  Tab(text: 'Weekly'),
                  Tab(text: 'Monthly'),
                ],
              ),
            ),
          ),
          
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  
                  // Driving Performance
                  _buildDrivingPerformance(),
                  
                  const SizedBox(height: 24),
                  
                  // Summary Section
                  _buildSummarySection(),
                  
                  const SizedBox(height: 24),
                  
                  // Alerts Breakdown
                  _buildAlertsBreakdown(),
                  
                  const SizedBox(height: 24),
                  
                  // 7-Day Safety Trend
                  _buildSafetyTrend(),
                  
                  const SizedBox(height: 24),
                  
                  // Achievements
                  _buildAchievements(),
                  
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrivingPerformance() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Driving Performance',
            style: AppTheme.titleMedium.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            'Your overall safety evaluation',
            style: AppTheme.bodySmall.copyWith(
              color: AppTheme.textSecondaryDark,
            ),
          ),
          const SizedBox(height: 24),
          // Score Circle
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 160,
                  height: 160,
                  child: CircularProgressIndicator(
                    value: (_currentData['score'] as int) / 100,
                    strokeWidth: 12,
                    backgroundColor: AppTheme.darkCardAlt,
                    valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryTeal),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Column(
                  children: [
                    Text(
                      '${_currentData['score']}%',
                      style: AppTheme.displayMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Safety Score',
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.textSecondaryDark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.primaryTeal.withOpacity(0.2),
                borderRadius: BorderRadius.circular(AppTheme.radiusRound),
              ),
              child: Text(
                '${_currentData['improvement']} Improvement',
                style: AppTheme.labelMedium.copyWith(
                  color: AppTheme.primaryTeal,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              'Excellent driving behaviour!',
              style: AppTheme.bodySmall.copyWith(
                color: AppTheme.primaryTeal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummarySection() {
    final tabLabel = _currentTab == 'Daily' ? "Today's" : _currentTab;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$tabLabel Summary',
          style: AppTheme.titleMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildSummaryCard(
              'Driving Hours',
              _currentData['drivingHours'] as String,
              _currentData['drivingHoursChange'] as String,
              true,
            ),
            const SizedBox(width: 12),
            _buildSummaryCard(
              'Alerts Today',
              '${_currentData['alerts']}',
              _currentData['alertsChange'] as String,
              (_currentData['alertsChange'] as String).startsWith('-'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildSummaryCard(
              'Distance',
              _currentData['distance'] as String,
              _currentData['distanceChange'] as String,
              true,
            ),
            const SizedBox(width: 12),
            _buildSummaryCard(
              'Safety Score',
              _currentData['safetyScore'] as String,
              _currentData['safetyScoreChange'] as String,
              true,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSummaryCard(String label, String value, String change, bool isPositive) {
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
            Text(
              value,
              style: AppTheme.titleLarge.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              change,
              style: AppTheme.labelSmall.copyWith(
                color: isPositive ? AppTheme.primaryTeal : AppTheme.dangerRed,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertsBreakdown() {
    final total = (_currentData['drowsiness'] as int) +
        (_currentData['phone'] as int) +
        (_currentData['distraction'] as int) +
        (_currentData['smoking'] as int);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Alerts Breakdown',
          style: AppTheme.titleMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        _buildAlertBar('Drowsiness', _currentData['drowsiness'] as int, total, AppTheme.dangerRed),
        _buildAlertBar('Phone', _currentData['phone'] as int, total, AppTheme.accentOrange),
        _buildAlertBar('Distraction', _currentData['distraction'] as int, total, AppTheme.warningAmber),
        _buildAlertBar('Smoking', _currentData['smoking'] as int, total, AppTheme.primaryTeal),
      ],
    );
  }

  Widget _buildAlertBar(String label, int count, int total, Color color) {
    final percentage = total > 0 ? count / total : 0.0;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: AppTheme.bodyMedium.copyWith(
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                color: AppTheme.darkCardAlt,
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: percentage,
                child: Container(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 40,
            child: Text(
              '$count/$total',
              style: AppTheme.labelSmall.copyWith(
                color: AppTheme.textSecondaryDark,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyTrend() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '7-Day Safety Trend',
          style: AppTheme.titleMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          height: 120,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.darkCard,
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          ),
          child: CustomPaint(
            size: const Size(double.infinity, 88),
            painter: _TrendChartPainter(),
          ),
        ),
      ],
    );
  }

  Widget _buildAchievements() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Achievements',
              style: AppTheme.titleMedium.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'view all',
                style: AppTheme.bodySmall.copyWith(
                  color: AppTheme.primaryTeal,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _buildAchievementCard('Safe Driver', '7 days streak', true),
        _buildAchievementCard('Alert Master', 'Zero alerts for 3 days', false),
        _buildAchievementCard('Road Warrior', '1000+ km traveled', false),
      ],
    );
  }

  Widget _buildAchievementCard(String title, String subtitle, bool unlocked) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: unlocked ? AppTheme.primaryTeal.withOpacity(0.2) : AppTheme.darkCardAlt,
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            ),
            child: Icon(
              Icons.emoji_events,
              color: unlocked ? AppTheme.primaryTeal : AppTheme.textSecondaryDark,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.bodyMedium.copyWith(
                    color: Colors.white,
                  ),
                ),
                Text(
                  subtitle,
                  style: AppTheme.labelSmall.copyWith(
                    color: AppTheme.textSecondaryDark,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: unlocked ? AppTheme.primaryTeal : AppTheme.textSecondaryDark,
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            ),
            child: Text(
              unlocked ? 'Unlocked' : 'Locked',
              style: AppTheme.labelSmall.copyWith(
                color: Colors.white,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom painter for the trend chart
class _TrendChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.accentOrange
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final dotPaint = Paint()
      ..color = AppTheme.accentOrange
      ..style = PaintingStyle.fill;

    // Sample data points
    final points = [0.3, 0.4, 0.35, 0.5, 0.45, 0.7, 0.8];
    final path = Path();
    
    for (var i = 0; i < points.length; i++) {
      final x = (size.width / (points.length - 1)) * i;
      final y = size.height - (size.height * points[i]);
      
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      
      // Draw dots
      canvas.drawCircle(Offset(x, y), 4, dotPaint);
    }
    
    canvas.drawPath(path, paint);

    // Draw day labels
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const textStyle = TextStyle(color: AppTheme.textSecondaryDark, fontSize: 10);
    
    for (var i = 0; i < days.length; i++) {
      final x = (size.width / (days.length - 1)) * i;
      final textSpan = TextSpan(text: days[i], style: textStyle);
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(x - textPainter.width / 2, size.height + 4));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
