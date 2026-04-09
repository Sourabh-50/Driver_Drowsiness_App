import 'package:flutter/material.dart';

import '../../core/theme/dashboard_theme.dart';

/// Drivers management screen
class DriversScreen extends StatelessWidget {
  const DriversScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Drivers',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.person_add),
                  label: const Text('Add Driver'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Search and filter
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search drivers...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: DashboardTheme.darkCard,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: DashboardTheme.darkCard,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.filter_list),
                      const SizedBox(width: 8),
                      const Text('Filter'),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Drivers table
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: DashboardTheme.darkCard,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    // Table header
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.white.withOpacity(0.1),
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Expanded(flex: 3, child: Text('Driver', style: TextStyle(fontWeight: FontWeight.w600))),
                          const Expanded(flex: 2, child: Text('Status', style: TextStyle(fontWeight: FontWeight.w600))),
                          const Expanded(flex: 2, child: Text('Last Trip', style: TextStyle(fontWeight: FontWeight.w600))),
                          const Expanded(flex: 1, child: Text('Score', style: TextStyle(fontWeight: FontWeight.w600))),
                          const SizedBox(width: 80),
                        ],
                      ),
                    ),
                    
                    // Table rows
                    Expanded(
                      child: ListView(
                        children: [
                          _DriverRow(name: 'Rahul Sharma', email: 'rahul@example.com', status: 'active', lastTrip: 'Today, 2:00 PM', score: 95),
                          _DriverRow(name: 'Amit Kumar', email: 'amit@example.com', status: 'driving', lastTrip: 'Ongoing', score: 88),
                          _DriverRow(name: 'Vikram Singh', email: 'vikram@example.com', status: 'active', lastTrip: 'Today, 10:00 AM', score: 92),
                          _DriverRow(name: 'Suresh Patel', email: 'suresh@example.com', status: 'driving', lastTrip: 'Ongoing', score: 97),
                          _DriverRow(name: 'Rajesh Verma', email: 'rajesh@example.com', status: 'inactive', lastTrip: 'Yesterday', score: 85),
                        ],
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
  }
}

class _DriverRow extends StatelessWidget {
  final String name;
  final String email;
  final String status;
  final String lastTrip;
  final int score;

  const _DriverRow({
    required this.name,
    required this.email,
    required this.status,
    required this.lastTrip,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    String statusText;
    
    switch (status) {
      case 'driving':
        statusColor = DashboardTheme.safeGreen;
        statusText = 'Driving';
        break;
      case 'active':
        statusColor = DashboardTheme.primaryBlue;
        statusText = 'Active';
        break;
      default:
        statusColor = DashboardTheme.textSecondary;
        statusText = 'Inactive';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withOpacity(0.05),
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: DashboardTheme.primaryBlue.withOpacity(0.2),
                  child: Text(
                    name[0],
                    style: const TextStyle(
                      color: DashboardTheme.primaryBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.w500)),
                    Text(email, style: TextStyle(color: DashboardTheme.textSecondary, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: statusColor,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    statusText,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(lastTrip),
          ),
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _getScoreColor(score).withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                score.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _getScoreColor(score),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(
            width: 80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.visibility_outlined, size: 20),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_vert, size: 20),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getScoreColor(int score) {
    if (score >= 90) return DashboardTheme.safeGreen;
    if (score >= 75) return DashboardTheme.warningAmber;
    return DashboardTheme.dangerRed;
  }
}
