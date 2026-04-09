import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_theme.dart';

/// The main START/STOP drive button - large, prominent, easy to tap
class DriveButton extends StatefulWidget {
  final bool isActive;
  final bool canStart;
  final VoidCallback onPressed;

  const DriveButton({
    super.key,
    required this.isActive,
    required this.canStart,
    required this.onPressed,
  });

  @override
  State<DriveButton> createState() => _DriveButtonState();
}

class _DriveButtonState extends State<DriveButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
    HapticFeedback.lightImpact();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.canStart || widget.isActive;
    final gradient = widget.isActive
        ? AppTheme.dangerGradient
        : AppTheme.safeGradient;
    final disabledColor = Colors.grey.shade600;

    return GestureDetector(
      onTapDown: isEnabled ? _onTapDown : null,
      onTapUp: isEnabled ? _onTapUp : null,
      onTapCancel: isEnabled ? _onTapCancel : null,
      onTap: isEnabled
          ? () {
              HapticFeedback.mediumImpact();
              widget.onPressed();
            }
          : null,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          );
        },
        child: Container(
          width: double.infinity,
          height: 72,
          decoration: BoxDecoration(
            gradient: isEnabled ? gradient : null,
            color: isEnabled ? null : disabledColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: isEnabled
                ? [
                    BoxShadow(
                      color: (widget.isActive
                              ? AppTheme.dangerRed
                              : AppTheme.safeGreen)
                          .withOpacity(0.4),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                widget.isActive
                    ? Icons.stop_rounded
                    : Icons.play_arrow_rounded,
                size: 32,
                color: Colors.white,
              ),
              const SizedBox(width: 12),
              Text(
                widget.isActive ? 'STOP DRIVE' : 'START DRIVE',
                style: AppTheme.titleLarge.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
