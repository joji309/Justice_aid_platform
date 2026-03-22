import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/justice_provider.dart';
import '../models/legal_resource.dart';

/// Legal Resources Screen - Displays legal aid centers, helplines, and government offices
class LegalResourcesScreen extends StatefulWidget {
  const LegalResourcesScreen({Key? key}) : super(key: key);

  @override
  State<LegalResourcesScreen> createState() => _LegalResourcesScreenState();
}

class _LegalResourcesScreenState extends State<LegalResourcesScreen> {
  String _selectedType = 'All';
  final List<String> _types = ['All', 'Government', 'Helpline', 'Legal Aid Center'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Legal Resources & Helplines'),
            Text(
              'Access justice centers and support',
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
            // Type Filter
            Text(
              'Filter By Type',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _types.map((type) {
                final isSelected = _selectedType == type;
                return FilterChip(
                  label: Text(type),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _selectedType = selected ? type : 'All';
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Resources List
            Consumer<JusticeProvider>(
              builder: (context, provider, _) {
                final allResources = provider.resources;
                final filteredResources = _selectedType == 'All'
                    ? allResources
                    : allResources.where((r) => r.type == _selectedType).toList();

                if (filteredResources.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Column(
                        children: [
                          Icon(
                            Icons.folder_open,
                            size: 48,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No resources found',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredResources.length,
                  itemBuilder: (context, index) {
                    final resource = filteredResources[index];
                    return _ResourceCard(resource: resource);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Resource Card Widget
class _ResourceCard extends StatelessWidget {
  final LegalResource resource;

  const _ResourceCard({required this.resource});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with type badge
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        resource.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        resource.type,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                if (resource.isGovernment)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'Government',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.blue.shade700,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),

            // Description
            Text(
              resource.description,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),

            // Contact Details
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  _ContactDetail(icon: Icons.phone, text: resource.phone),
                  if (resource.email != null) ...[
                    const SizedBox(height: 8),
                    _ContactDetail(icon: Icons.email, text: resource.email!),
                  ],
                  if (resource.location.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    _ContactDetail(icon: Icons.location_on, text: resource.location),
                  ],
                  if (resource.timings != null) ...[
                    const SizedBox(height: 8),
                    _ContactDetail(icon: Icons.schedule, text: resource.timings!),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Calling ${resource.phone}...')),
                      );
                    },
                    icon: const Icon(Icons.call),
                    label: const Text('Call'),
                  ),
                ),
                const SizedBox(width: 8),
                if (resource.website != null)
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Opening ${resource.website}...')),
                        );
                      },
                      icon: const Icon(Icons.open_in_browser),
                      label: const Text('Visit'),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Contact Detail Widget
class _ContactDetail extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ContactDetail({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }
}
