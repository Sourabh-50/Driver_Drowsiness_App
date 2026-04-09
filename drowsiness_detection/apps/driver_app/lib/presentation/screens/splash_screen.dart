import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';

/// Splash Screen - Displays Lookout logo animation
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.elasticOut),
      ),
    );

    _controller.forward();

    // Navigate to welcome after animation
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        context.goNamed('welcome');
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: Transform.scale(
                scale: _scaleAnimation.value,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Lookout Logo
                    _buildLogo(),
                    const SizedBox(height: 24),
                    // App Name
                    Text(
                      'Lookout',
                      style: AppTheme.displayMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppTheme.tealGradient,
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryTeal.withOpacity(0.4),
            blurRadius: 30,
            spreadRadius: 10,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Umbrella icon (representing protection/lookout)
          CustomPaint(
            size: const Size(100, 100),
            painter: _LookoutLogoPainter(),
          ),
        ],
      ),
    );
  }
}

/// Custom painter for Lookout logo - umbrella with road
class _LookoutLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final orangePaint = Paint()
      ..color = AppTheme.accentOrange
      ..style = PaintingStyle.fill;

    final darkPaint = Paint()
      ..color = AppTheme.darkBg
      ..style = PaintingStyle.fill;

    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // Draw umbrella top (semi-circle)
    final umbrellaPath = Path();
    umbrellaPath.moveTo(size.width * 0.1, size.height * 0.45);
    umbrellaPath.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.05,
      size.width * 0.9,
      size.height * 0.45,
    );
    umbrellaPath.close();
    canvas.drawPath(umbrellaPath, orangePaint);

    // Draw umbrella handle
    final handleRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(size.width * 0.47, size.height * 0.45, size.width * 0.06, size.height * 0.3),
      const Radius.circular(4),
    );
    canvas.drawRRect(handleRect, darkPaint);

    // Draw road stripes (perspective lines)
    for (var i = 0; i < 3; i++) {
      final stripeRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.45 + (i * size.width * 0.03),
          size.height * 0.55 + (i * size.height * 0.08),
          size.width * 0.04 - (i * 0.005),
          size.height * 0.06,
        ),
        const Radius.circular(2),
      );
      canvas.drawRRect(stripeRect, whitePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
