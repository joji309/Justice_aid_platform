import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/justice_provider.dart';
import 'report_grievance_screen.dart';
import 'find_lawyer_screen.dart';
import 'legal_resources_screen.dart';
import 'my_complaints_screen.dart';
import 'about_sdg_screen.dart';

/// HomeScreen - Main dashboard and navigation hub for the Justice Platform
/// Displays key features and statistics related to pursuing justice and accessing legal aid
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // List of screens for bottom navigation
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const _DashboardView(),
      const MyComplaintsScreen(),
      const FindLawyerScreen(),
      const LegalResourcesScreen(),
      const AboutSdgScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment),
            label: 'My Complaints',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_search),
            label: 'Find Lawyer',
          ),
          NavigationDestination(
            icon: Icon(Icons.gavel),
            label: 'Resources',
          ),
          NavigationDestination(
            icon: Icon(Icons.info),
            label: 'About SDG',
          ),
        ],
      ),
    );
  }
}

/// Dashboard View - Shows main features and statistics
class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Justice Aid Platform'),
            Text(
              'SDG 16: Peace, Justice & Institutions',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Consumer<JusticeProvider>(
        builder: (context, provider, _) {
          final totalComplaints = provider.getTotalComplaints();
          final resolved = provider.getResolvedComplaints();
          final pending = provider.getPendingComplaints();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome & Mission Section
                Card(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome to Justice Aid',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Theme.of(context).colorScheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Empowering citizens to access justice and protect their rights for a stronger India',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Statistics Section
                Text(
                  'Your Justice Journey',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    _StatCard(
                      label: 'Total\nComplaints',
                      value: totalComplaints.toString(),
                      color: Colors.blue,
                    ),
                    _StatCard(
                      label: 'Resolved',
                      value: resolved.toString(),
                      color: Colors.green,
                    ),
                    _StatCard(
                      label: 'Pending',
                      value: pending.toString(),
                      color: Colors.orange,
                    ),
                  ],
                ),
                const SizedBox(height: 28),

                // Quick Actions Section
                Text(
                  'Quick Actions',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                _QuickActionButton(
                  icon: Icons.edit_note,
                  title: 'Report Grievance',
                  subtitle: 'File a complaint about any injustice',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ReportGrievanceScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 8),
                _QuickActionButton(
                  icon: Icons.person_search,
                  title: 'Find Legal Help',
                  subtitle: 'Connect with qualified legal professionals',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FindLawyerScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 8),
                _QuickActionButton(
                  icon: Icons.folder_open,
                  title: 'Legal Resources',
                  subtitle: 'Access legal aid centers and helplines',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LegalResourcesScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 28),

                // Educational Content
                Text(
                  'Know Your Rights',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                _InfoCard(
                  icon: Icons.school,
                  title: 'Right to Constitutional Remedies',
                  description: 'Every citizen has the right to move the Supreme Court or High Court for enforcement of fundamental rights.',
                ),
                const SizedBox(height: 8),
                _InfoCard(
                  icon: Icons.balance,
                  title: 'Equal Protection of Law',
                  description: 'The state shall not deny any person equality before the law or equal protection of laws.',
                ),
                const SizedBox(height: 8),
                _InfoCard(
                  icon: Icons.verified,
                  title: 'Access to Justice',
                  description: 'Legal aid is available to people who cannot afford legal assistance.',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Statistics Card Widget
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.withValues(alpha: 0.7), color.withValues(alpha: 0.4)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                value,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Quick Action Button Widget
class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward, color: Theme.of(context).colorScheme.primary),
        onTap: onTap,
      ),
    );
  }
}

/// Information Card Widget
class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
