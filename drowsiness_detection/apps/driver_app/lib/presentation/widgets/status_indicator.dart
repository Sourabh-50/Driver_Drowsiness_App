import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/entities/driver_state.dart';

/// Large circular status indicator - THE primary visual element
/// Shows SAFE (green), WARNING (amber), or DROWSY (red)
class StatusIndicator extends StatefulWidget {
  final DriverStatus status;
  final double size;
  final bool animate;

  const StatusIndicator({
    super.key,
    required this.status,
    this.size = 200,
    this.animate = true,
  });

  @override
  State<StatusIndicator> createState() => _StatusIndicatorState();
}

class _StatusIndicatorState extends State<StatusIndicator>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _rotationController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: _getPulseDuration(),
    )..repeat(reverse: true);

    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  Duration _getPulseDuration() {
    switch (widget.status) {
      case DriverStatus.safe:
        return const Duration(milliseconds: 2000);
      case DriverStatus.warning:
        return const Duration(milliseconds: 1000);
      case DriverStatus.drowsy:
        return const Duration(milliseconds: 400);
      case DriverStatus.unknown:
        return const Duration(milliseconds: 2000);
    }
  }

  @override
  void didUpdateWidget(StatusIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.status != widget.status) {
      _pulseController.duration = _getPulseDuration();
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = _getStatusColors();
    final gradient = _getStatusGradient();

    return AnimatedBuilder(
      animation: Listenable.merge([_pulseAnimation, _rotationController]),
      builder: (context, child) {
        return Transform.scale(
          scale: widget.animate ? _pulseAnimation.value : 1.0,
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer glow
                Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: colors.primary.withOpacity(0.3),
                        blurRadius: 40,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                ),

                // Rotating arc (for warning/drowsy states)
                if (widget.status != DriverStatus.safe)
                  Transform.rotate(
                    angle: _rotationController.value * 2 * math.pi,
                    child: CustomPaint(
                      size: Size(widget.size, widget.size),
                      painter: _ArcPainter(
                        color: colors.primary.withOpacity(0.5),
                        strokeWidth: 4,
                      ),
                    ),
                  ),

                // Main circle
                Container(
                  width: widget.size * 0.85,
                  height: widget.size * 0.85,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: gradient,
                    border: Border.all(
                      color: colors.primary.withOpacity(0.5),
                      width: 3,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getStatusIcon(),
                          size: widget.size * 0.25,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _getStatusText(),
                          style: AppTheme.headlineLarge.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _StatusColors _getStatusColors() {
    switch (widget.status) {
      case DriverStatus.safe:
        return _StatusColors(AppTheme.safeGreen, AppTheme.primaryGreen);
      case DriverStatus.warning:
        return _StatusColors(AppTheme.warningAmber, const Color(0xFFFF8F00));
      case DriverStatus.drowsy:
        return _StatusColors(AppTheme.dangerRed, AppTheme.criticalRed);
      case DriverStatus.unknown:
        return _StatusColors(Colors.grey, Colors.grey.shade700);
    }
  }

  LinearGradient _getStatusGradient() {
    switch (widget.status) {
      case DriverStatus.safe:
        return AppTheme.safeGradient;
      case DriverStatus.warning:
        return AppTheme.warningGradient;
      case DriverStatus.drowsy:
        return AppTheme.dangerGradient;
      case DriverStatus.unknown:
        return LinearGradient(
          colors: [Colors.grey.shade600, Colors.grey.shade700],
        );
    }
  }

  IconData _getStatusIcon() {
    switch (widget.status) {
      case DriverStatus.safe:
        return Icons.check_circle_outline;
      case DriverStatus.warning:
        return Icons.warning_amber_rounded;
      case DriverStatus.drowsy:
        return Icons.error_outline;
      case DriverStatus.unknown:
        return Icons.help_outline;
    }
  }

  String _getStatusText() {
    switch (widget.status) {
      case DriverStatus.safe:
        return 'SAFE';
      case DriverStatus.warning:
        return 'ALERT';
      case DriverStatus.drowsy:
        return 'DROWSY';
      case DriverStatus.unknown:
        return '---';
    }
  }
}

class _StatusColors {
  final Color primary;
  final Color secondary;

  _StatusColors(this.primary, this.secondary);
}

class _ArcPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  _ArcPainter({required this.color, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.drawArc(rect, 0, math.pi / 2, false, paint);
    canvas.drawArc(rect, math.pi, math.pi / 2, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
