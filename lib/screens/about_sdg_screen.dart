import 'package:flutter/material.dart';

/// About SDG Screen - Educational content about SDG 16
class AboutSdgScreen extends StatelessWidget {
  const AboutSdgScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('About SDG 16'),
            Text(
              'Peace, Justice & Strong Institutions',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SDG 16 Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.indigo.shade600,
                    Colors.indigo.shade400,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'UN Sustainable Development Goal 16',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Promote peaceful and inclusive societies',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Vision
            _SectionCard(
              icon: Icons.visibility,
              title: 'Our Vision',
              content:
                  'To build peaceful, just, and inclusive societies where everyone has equal access to justice and protection under law.',
            ),
            const SizedBox(height: 16),

            // Key Issues
            _SectionCard(
              icon: Icons.warning,
              title: 'Key Issues We Address',
              content:
                  '• High rates of corruption in institutions\n'
                  '• Limited access to justice for marginalized groups\n'
                  '• Weak governance and accountability\n'
                  '• Violence and crime affecting communities\n'
                  '• Lack of legal awareness among citizens',
            ),
            const SizedBox(height: 16),

            // How We Help
            Text(
              'How This App Helps',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _FeatureItem(
              number: '1',
              title: 'Empower Citizens',
              description: 'Enable citizens to report grievances and hold institutions accountable',
            ),
            const SizedBox(height: 12),
            _FeatureItem(
              number: '2',
              title: 'Access to Justice',
              description: 'Connect people with legal professionals and aid centers',
            ),
            const SizedBox(height: 12),
            _FeatureItem(
              number: '3',
              title: 'Legal Awareness',
              description: 'Educate people about their constitutional rights and protections',
            ),
            const SizedBox(height: 12),
            _FeatureItem(
              number: '4',
              title: 'Transparency',
              description: 'Create records of complaints to promote institutional accountability',
            ),
            const SizedBox(height: 24),

            // SDG Targets
            Text(
              'SDG 16 Targets',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _TargetItem(
              'Reduce violence and related death rates',
            ),
            const SizedBox(height: 8),
            _TargetItem(
              'End abuse, exploitation of children',
            ),
            const SizedBox(height: 8),
            _TargetItem(
              'Promote rule of law and equal access to justice',
            ),
            const SizedBox(height: 8),
            _TargetItem(
              'Reduce corruption and bribery',
            ),
            const SizedBox(height: 8),
            _TargetItem(
              'Develop effective, accountable institutions',
            ),
            const SizedBox(height: 24),

            // Call to Action
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                border: Border.all(color: Colors.green.shade300, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.favorite, color: Colors.green.shade700, size: 24),
                      const SizedBox(width: 8),
                      Text(
                        'Make a Difference',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Use this platform to:\n'
                    '✓ Report injustices\n'
                    '✓ Know your rights\n'
                    '✓ Access legal help\n'
                    '✓ Build stronger institutions\n'
                    '✓ Create a just society',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Footer
            Center(
              child: Column(
                children: [
                  Text(
                    'Justice Aid Platform',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Contributing to UN Sustainable Development Goals',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Version 1.0.0',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

/// Section Card Widget
class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;

  const _SectionCard({
    required this.icon,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).colorScheme.primary, size: 28),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

/// Feature Item Widget
class _FeatureItem extends StatelessWidget {
  final String number;
  final String title;
  final String description;

  const _FeatureItem({
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).colorScheme.primary,
          ),
          child: Center(
            child: Text(
              number,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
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
    );
  }
}

/// Target Item Widget
class _TargetItem extends StatelessWidget {
  final String target;

  const _TargetItem(this.target);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            color: Colors.indigo.shade700,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              target,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
