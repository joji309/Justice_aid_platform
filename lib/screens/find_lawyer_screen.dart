import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/justice_provider.dart';
import '../models/lawyer.dart';

/// Find Lawyer Screen - Helps users find qualified legal professionals
class FindLawyerScreen extends StatefulWidget {
  const FindLawyerScreen({Key? key}) : super(key: key);

  @override
  State<FindLawyerScreen> createState() => _FindLawyerScreenState();
}

class _FindLawyerScreenState extends State<FindLawyerScreen> {
  String _searchFilter = 'all'; // 'all', 'specialization', 'location'
  List<Lawyer> _filteredLawyers = [];

  @override
  void initState() {
    super.initState();
    final provider = context.read<JusticeProvider>();
    _filteredLawyers = provider.lawyers;
  }

  /// Update search results based on filter type
  void _updateSearch(String query) {

    final provider = context.read<JusticeProvider>();
    if (query.isEmpty) {
      setState(() {
        _filteredLawyers = provider.lawyers;
      });
      return;
    }

    if (_searchFilter == 'specialization') {
      _filteredLawyers = provider.searchLawyersBySpecialization(query);
    } else if (_searchFilter == 'location') {
      _filteredLawyers = provider.searchLawyersByLocation(query);
    } else {
      // Search by name
      final allLawyers = provider.lawyers;
      _filteredLawyers = allLawyers
          .where((lawyer) =>
              lawyer.name.toLowerCase().contains(query.toLowerCase()) ||
              lawyer.specialization.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Find Legal Professional'),
            Text(
              'Search qualified lawyers',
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
            // Search Filter Selection
            Text(
              'Search By',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(label: Text('All'), value: 'all'),
                      ButtonSegment(label: Text('Area'), value: 'specialization'),
                      ButtonSegment(label: Text('Location'), value: 'location'),
                    ],
                    selected: {_searchFilter},
                    onSelectionChanged: (value) {
                      setState(() {
                        _searchFilter = value.first;
                      });
                      final provider = context.read<JusticeProvider>();
                      setState(() {
                        _filteredLawyers = provider.lawyers;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Search Field
            TextField(
              onChanged: _updateSearch,
              decoration: InputDecoration(
                hintText: _searchFilter == 'specialization'
                    ? 'Search by area of law...'
                    : _searchFilter == 'location'
                        ? 'Search by city...'
                        : 'Search by name or area...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              ),
            ),
            const SizedBox(height: 16),

            // Results Count
            Text(
              'Found ${_filteredLawyers.length} lawyer(s)',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 12),

            // Lawyers List
            if (_filteredLawyers.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Column(
                    children: [
                      Icon(
                        Icons.person_search,
                        size: 48,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No lawyers found',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _filteredLawyers.length,
                itemBuilder: (context, index) {
                  final lawyer = _filteredLawyers[index];
                  return _LawyerCard(lawyer: lawyer);
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// Lawyer Card Widget - Displays lawyer details
class _LawyerCard extends StatelessWidget {
  final Lawyer lawyer;

  const _LawyerCard({required this.lawyer});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Name and Rating
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lawyer.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        lawyer.specialization,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.star, size: 20, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          lawyer.rating.toString(),
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${lawyer.experience} yrs exp',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),

            // Location, Phone, Email
            _DetailRow(icon: Icons.location_on, text: lawyer.location),
            const SizedBox(height: 8),
            _DetailRow(icon: Icons.phone, text: lawyer.phone),
            const SizedBox(height: 8),
            _DetailRow(icon: Icons.email, text: lawyer.email),

            // Languages
            if (lawyer.languages != null && lawyer.languages!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Wrap(
                  spacing: 8,
                  children: [
                    const Text('Languages: ', style: TextStyle(fontSize: 12)),
                    ...lawyer.languages!.map((lang) => Chip(
                      label: Text(lang, style: const TextStyle(fontSize: 11)),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    )),
                  ],
                ),
              ),

            const SizedBox(height: 12),

            // Consultation Info
            Container(
              decoration: BoxDecoration(
                color: lawyer.offersFreeConsultation ? Colors.green.shade50 : Colors.blue.shade50,
                borderRadius: BorderRadius.circular(6),
              ),
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lawyer.offersFreeConsultation ? 'Free Consultation' : 'Paid Consultation',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: lawyer.offersFreeConsultation ? Colors.green.shade700 : Colors.blue.shade700,
                        ),
                      ),
                      if (lawyer.consultationFee != null && !lawyer.offersFreeConsultation)
                        Text(
                          '₹${lawyer.consultationFee?.toStringAsFixed(0) ?? '0'}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Contact requested for ${lawyer.name}')),
                      );
                    },
                    child: const Text('Contact'),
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

/// Detail Row Widget for displaying lawyer details
class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _DetailRow({required this.icon, required this.text});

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
