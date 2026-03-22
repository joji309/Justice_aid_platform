import 'package:flutter/material.dart';
import '../models/complaint.dart';
import '../models/lawyer.dart';
import '../models/legal_resource.dart';
import '../services/justice_service.dart';

/// JusticeProvider - State management for the Justice Platform app
/// Uses ChangeNotifier pattern to manage app state
class JusticeProvider extends ChangeNotifier {
  final JusticeService _service = JusticeService();

  // State variables
  List<Complaint> _complaints = [];
  List<Lawyer> _lawyers = [];
  List<LegalResource> _resources = [];
  String _selectedCategory = 'All';
  String _selectedLocation = 'All';

  JusticeProvider() {
    _initializeData();
  }

  // Getters
  List<Complaint> get complaints => List.from(_complaints);
  List<Lawyer> get lawyers => List.from(_lawyers);
  List<LegalResource> get resources => List.from(_resources);
  String get selectedCategory => _selectedCategory;
  String get selectedLocation => _selectedLocation;

  /// Initialize data from service
  void _initializeData() {
    _complaints = _service.getComplaints();
    _lawyers = _service.getLawyers();
    _resources = _service.getResources();
    notifyListeners();
  }

  /// Add a new complaint
  void submitComplaint({
    required String title,
    required String description,
    required String category,
    required DateTime dateOfIncident,
    required String location,
  }) {
    final complaint = _service.addComplaint(
      title: title,
      description: description,
      category: category,
      dateOfIncident: dateOfIncident,
      location: location,
    );
    _complaints.add(complaint);
    notifyListeners();
  }

  /// Update complaint status
  void updateComplaintStatus(String complaintId, String newStatus) {
    final complaint = _service.getComplaintById(complaintId);
    if (complaint != null) {
      final updated = complaint.copyWith(status: newStatus);
      _service.updateComplaint(updated);
      final index = _complaints.indexWhere((c) => c.id == complaintId);
      if (index >= 0) {
        _complaints[index] = updated;
        notifyListeners();
      }
    }
  }

  /// Get complaint by ID
  Complaint? getComplaintById(String id) => _service.getComplaintById(id);

  /// Search lawyers by specialization
  List<Lawyer> searchLawyersBySpecialization(String specialization) {
    return _service.getLawyers(specialization: specialization);
  }

  /// Search lawyers by location
  List<Lawyer> searchLawyersByLocation(String location) {
    return _service.getLawyersByLocation(location);
  }

  /// Set selected category filter
  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  /// Set selected location filter
  void setSelectedLocation(String location) {
    _selectedLocation = location;
    notifyListeners();
  }

  /// Get filtered complaints based on category
  List<Complaint> getComplaintsByCategory(String category) {
    if (category == 'All') {
      return complaints;
    }
    return _complaints.where((c) => c.category == category).toList();
  }

  /// Get complaint statistics
  Map<String, int> getComplaintStats() => _service.getComplaintStats();

  /// Get total number of filed complaints
  int getTotalComplaints() => _complaints.length;

  /// Get number of resolved complaints
  int getResolvedComplaints() =>
      _complaints.where((c) => c.status == 'Resolved').length;

  /// Get pending complaints count
  int getPendingComplaints() =>
      _complaints.where((c) => c.status == 'Under Review' || c.status == 'Submitted').length;
}
