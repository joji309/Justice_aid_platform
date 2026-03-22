import 'dart:math';
import '../models/complaint.dart';
import '../models/lawyer.dart';
import '../models/legal_resource.dart';

/// JusticeService - Handles all business logic for the Justice Platform
/// This service manages complaints, legal professionals, and justice resources
class JusticeService {
  // Sample data - In production, this would come from a backend API
  final List<Complaint> _complaints = [];
  final List<Lawyer> _lawyers = _getDefaultLawyers();
  final List<LegalResource> _resources = _getDefaultResources();

  /// Retrieve all complaints filed by user
  List<Complaint> getComplaints() => List.from(_complaints);

  /// Add a new complaint
  /// Returns the created complaint with assigned ID and reference number
  Complaint addComplaint({
    required String title,
    required String description,
    required String category,
    required DateTime dateOfIncident,
    required String location,
  }) {
    final complaint = Complaint(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      category: category,
      dateOfIncident: dateOfIncident,
      location: location,
      status: 'Submitted',
      dateSubmitted: DateTime.now(),
      referenceNumber: _generateReferenceNumber(),
    );

    _complaints.add(complaint);
    return complaint;
  }

  /// Update an existing complaint
  void updateComplaint(Complaint complaint) {
    final index = _complaints.indexWhere((c) => c.id == complaint.id);
    if (index >= 0) {
      _complaints[index] = complaint;
    }
  }

  /// Get complaint by ID
  Complaint? getComplaintById(String id) {
    try {
      return _complaints.firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get all lawyers or filter by specialization
  List<Lawyer> getLawyers({String? specialization}) {
    if (specialization == null) {
      return List.from(_lawyers);
    }
    return _lawyers
        .where((l) => l.specialization.toLowerCase().contains(specialization.toLowerCase()))
        .toList();
  }

  /// Get lawyers by location
  List<Lawyer> getLawyersByLocation(String location) {
    return _lawyers
        .where((l) => l.location.toLowerCase().contains(location.toLowerCase()))
        .toList();
  }

  /// Get legal resources or filter by type
  List<LegalResource> getResources({String? type}) {
    if (type == null) {
      return List.from(_resources);
    }
    return _resources.where((r) => r.type == type).toList();
  }

  /// Get resources by location
  List<LegalResource> getResourcesByLocation(String location) {
    return _resources
        .where((r) => r.location.toLowerCase().contains(location.toLowerCase()))
        .toList();
  }

  /// Get complaint statistics
  Map<String, int> getComplaintStats() {
    final stats = <String, int>{};
    for (var complaint in _complaints) {
      stats[complaint.status] = (stats[complaint.status] ?? 0) + 1;
    }
    return stats;
  }

  /// Helper: Generate a unique reference number
  String _generateReferenceNumber() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    return 'JUS${DateTime.now().year}${String.fromCharCodes(
      Iterable.generate(6, (_) => chars.codeUnitAt(random.nextInt(chars.length))),
    )}';
  }

  /// Get default lawyers for demo
  static List<Lawyer> _getDefaultLawyers() => [
    Lawyer(
      id: '1',
      name: 'Advocate Rajesh Singh',
      specialization: 'Constitutional Law & Human Rights',
      location: 'Delhi',
      phone: '+91-98765-43210',
      email: 'rajesh.singh@lawyer.in',
      rating: 4.8,
      experience: 15,
      about: 'Specializes in constitutional rights and public interest litigation',
      languages: ['Hindi', 'English'],
      consultationFee: 500,
      offersFreeConsultation: true,
    ),
    Lawyer(
      id: '2',
      name: 'Advocate Priya Sharma',
      specialization: 'Labor & Employment Law',
      location: 'Mumbai',
      phone: '+91-98765-43211',
      email: 'priya.sharma@lawyer.in',
      rating: 4.6,
      experience: 12,
      about: 'Expert in labor disputes and workers rights',
      languages: ['Hindi', 'English', 'Marathi'],
      consultationFee: 600,
      offersFreeConsultation: false,
    ),
    Lawyer(
      id: '3',
      name: 'Advocate Amit Patel',
      specialization: 'Anti-Corruption & Consumer Protection',
      location: 'Bangalore',
      phone: '+91-98765-43212',
      email: 'amit.patel@lawyer.in',
      rating: 4.7,
      experience: 18,
      about: 'Fights corruption and protects consumer rights',
      languages: ['Hindi', 'English'],
      consultationFee: 700,
      offersFreeConsultation: true,
    ),
    Lawyer(
      id: '4',
      name: 'Advocate Neha Verma',
      specialization: 'Criminal & Women Rights',
      location: 'Delhi',
      phone: '+91-98765-43213',
      email: 'neha.verma@lawyer.in',
      rating: 4.9,
      experience: 10,
      about: 'Dedicated to protecting women and fighting crime',
      languages: ['Hindi', 'English', 'Punjabi'],
      consultationFee: 500,
      offersFreeConsultation: true,
    ),
  ];

  /// Get default resources for demo
  static List<LegalResource> _getDefaultResources() => [
    LegalResource(
      id: '1',
      name: 'National Legal Services Authority (NALSA)',
      type: 'Government',
      description: 'Provides free legal aid to disadvantaged sections',
      location: 'New Delhi',
      phone: '1800-180-1111',
      website: 'www.nalsa.gov.in',
      timings: 'Mon-Fri: 9 AM - 6 PM',
      isGovernment: true,
    ),
    LegalResource(
      id: '2',
      name: 'Legal Aid Society - Mumbai',
      type: 'Helpline',
      description: 'Free legal consultation for low-income citizens',
      location: 'Mumbai',
      phone: '1800-222-0001',
      email: 'help@legalaidsociety.org',
      timings: '24/7',
      isGovernment: false,
    ),
    LegalResource(
      id: '3',
      name: 'Anti-Corruption Bureau (ACB)',
      type: 'Government',
      description: 'Handles corruption complaints and investigations',
      location: 'Multiple Cities',
      phone: '1800-180-2000',
      website: 'www.acb.gov.in',
      isGovernment: true,
    ),
    LegalResource(
      id: '4',
      name: 'Consumer Rights Cell',
      type: 'Government Office',
      description: 'Protects consumer rights and handles complaints',
      location: 'Your State',
      phone: '1800-180-3333',
      timings: 'Mon-Fri: 10 AM - 5:30 PM',
      isGovernment: true,
    ),
    LegalResource(
      id: '5',
      name: 'Women Helpline - AMICA',
      type: 'Helpline',
      description: 'Support for women facing legal issues',
      location: 'Nationwide',
      phone: '181',
      timings: '24/7',
      isGovernment: false,
    ),
  ];
}
