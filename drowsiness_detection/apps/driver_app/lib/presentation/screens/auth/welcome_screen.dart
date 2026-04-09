import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';

/// Welcome Screen - First screen after splash with Sign Up / Get Started
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background with gradient overlay
          _buildBackground(),
          
          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const Spacer(flex: 2),
                  
                  // Logo and Title
                  _buildLogoSection(),
                  
                  const Spacer(flex: 3),
                  
                  // Buttons
                  _buildButtonSection(context),
                  
                  const SizedBox(height: 16),
                  
                  // Tagline
                  Text(
                    'AI-powered driver safety monitoring and alerts',
                    textAlign: TextAlign.center,
                    style: AppTheme.bodyMedium.copyWith(
                      color: AppTheme.textSecondaryDark,
                    ),
                  ),
                  
                  const SizedBox(height: 48),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.darkBg,
            Color(0xFF1A2332),
            AppTheme.darkBg,
          ],
        ),
      ),
      child: CustomPaint(
        painter: _BackgroundPatternPainter(),
        child: Container(),
      ),
    );
  }

  Widget _buildLogoSection() {
    return Column(
      children: [
        // Animated Logo
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppTheme.tealGradient,
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryTeal.withOpacity(0.3),
                blurRadius: 24,
                spreadRadius: 8,
              ),
            ],
          ),
          child: Center(
            child: CustomPaint(
              size: const Size(80, 80),
              painter: _LookoutLogoPainter(),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Lookout',
          style: AppTheme.displayMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildButtonSection(BuildContext context) {
    return Column(
      children: [
        // Sign Up Button (filled)
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () => context.goNamed('create-account'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentOrange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
              ),
              elevation: 0,
            ),
            child: Text(
              'Sign Up',
              style: AppTheme.labelLarge.copyWith(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Get Started Button (outlined)
        SizedBox(
          width: double.infinity,
          height: 56,
          child: OutlinedButton(
            onPressed: () => context.goNamed('sign-in'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.accentOrange,
              side: const BorderSide(color: AppTheme.accentOrange, width: 2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
              ),
            ),
            child: Text(
              'Get Started',
              style: AppTheme.labelLarge.copyWith(
                color: AppTheme.accentOrange,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Custom painter for Lookout logo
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

    // Draw umbrella top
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

    // Draw handle
    final handleRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(size.width * 0.47, size.height * 0.45, size.width * 0.06, size.height * 0.3),
      const Radius.circular(4),
    );
    canvas.drawRRect(handleRect, darkPaint);

    // Draw road stripes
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

/// Custom painter for subtle background pattern
class _BackgroundPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.02)
      ..style = PaintingStyle.fill;

    // Draw subtle road-like pattern
    for (var i = 0; i < 5; i++) {
      canvas.drawCircle(
        Offset(size.width * 0.2 + (i * 50), size.height * 0.3 + (i * 80)),
        20 + (i * 10).toDouble(),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
