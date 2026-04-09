import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';

/// Settings Screen - Preferences, Account, and System settings
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  double _alertVolume = 0.8;
  bool _vibration = true;
  bool _voiceAlerts = true;
  bool _darkMode = true;
  bool _locationAlwaysOn = true;
  bool _biometricLogin = false;
  bool _emailNotification = false;
  bool _pushNotification = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Settings',
          style: AppTheme.titleLarge.copyWith(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            
            // Preferences Section
            _buildSectionHeader('Preference'),
            _buildVolumeSlider(),
            _buildSwitchTile('Vibration', Icons.vibration, _vibration, (v) => setState(() => _vibration = v)),
            _buildSwitchTile('Voice Alerts', Icons.record_voice_over, _voiceAlerts, (v) => setState(() => _voiceAlerts = v)),
            _buildSwitchTile('Dark Mode', Icons.dark_mode, _darkMode, (v) => setState(() => _darkMode = v)),
            _buildSwitchTile('Location Always-On', Icons.location_on, _locationAlwaysOn, (v) => setState(() => _locationAlwaysOn = v)),
            _buildSwitchTile('Biometric Login', Icons.fingerprint, _biometricLogin, (v) => setState(() => _biometricLogin = v)),
            
            const SizedBox(height: 24),
            
            // Account Section
            _buildSectionHeader('Account'),
            _buildNavigationTile('Change Password', Icons.lock_outline, () {}),
            _buildSwitchTile('vibration', Icons.vibration, _vibration, (v) => setState(() => _vibration = v)),
            _buildSwitchTile('Email Notification', Icons.email_outlined, _emailNotification, (v) => setState(() => _emailNotification = v)),
            _buildSwitchTile('Push Notification', Icons.notifications_outlined, _pushNotification, (v) => setState(() => _pushNotification = v)),
            _buildNavigationTile('Language', Icons.language, () {}),
            
            const SizedBox(height: 24),
            
            // Support Section
            _buildNavigationTile('About', Icons.info_outline, () {}),
            _buildNavigationTile('Terms & Privacy', Icons.description_outlined, () {}),
            _buildNavigationTile('Help & Support', Icons.help_outline, () {}),
            _buildNavigationTile('Send Feedback', Icons.feedback_outlined, () {}),
            
            const SizedBox(height: 24),
            
            // Logout
            _buildDangerTile('Logout', Icons.logout, () {
              context.goNamed('welcome');
            }),
            _buildDangerTile('Delete Account', Icons.delete_forever, () {
              // Show confirmation dialog
            }, isDestructive: true),
            
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: Text(
        title,
        style: AppTheme.titleMedium.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildVolumeSlider() {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.volume_up, color: AppTheme.textSecondaryDark, size: 20),
              const SizedBox(width: 12),
              Text(
                'Alert Volume',
                style: AppTheme.bodyMedium.copyWith(color: Colors.white),
              ),
            ],
          ),
          Slider(
            value: _alertVolume,
            onChanged: (value) => setState(() => _alertVolume = value),
            activeColor: AppTheme.primaryTeal,
            inactiveColor: AppTheme.darkCardAlt,
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile(String title, IconData icon, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.textSecondaryDark, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: AppTheme.bodyMedium.copyWith(color: Colors.white),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppTheme.primaryTeal,
            activeTrackColor: AppTheme.primaryTeal.withOpacity(0.5),
            inactiveThumbColor: AppTheme.textSecondaryDark,
            inactiveTrackColor: AppTheme.darkCardAlt,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationTile(String title, IconData icon, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            child: Row(
              children: [
                Icon(icon, color: AppTheme.textSecondaryDark, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: AppTheme.bodyMedium.copyWith(color: Colors.white),
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppTheme.textSecondaryDark, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDangerTile(String title, IconData icon, VoidCallback onTap, {bool isDestructive = false}) {
    final color = isDestructive ? AppTheme.dangerRed : AppTheme.accentOrange;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            child: Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: AppTheme.bodyMedium.copyWith(color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
