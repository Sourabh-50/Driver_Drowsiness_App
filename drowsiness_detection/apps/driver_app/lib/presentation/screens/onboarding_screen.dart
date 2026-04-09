import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Onboarding screen placeholder
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            const Text('Welcome to DrowsyGuard'),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(24),
              child: FilledButton(
                onPressed: () => context.goNamed('device-pairing'),
                child: const Text('Get Started'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
