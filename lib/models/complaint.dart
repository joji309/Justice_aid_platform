/// Complaint Model - Represents a grievance filed by a citizen
class Complaint {
  final String id;
  final String title;
  final String description;
  final String category; // e.g., 'Corruption', 'Police', 'Land', 'Labor'
  final DateTime dateOfIncident;
  final String location;
  final String status; // 'Draft', 'Submitted', 'Under Review', 'Resolved'
  final DateTime dateSubmitted;
  final List<String>? attachments;
  final String? referenceNumber;

  Complaint({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.dateOfIncident,
    required this.location,
    required this.status,
    required this.dateSubmitted,
    this.attachments,
    this.referenceNumber,
  });

  /// Factory constructor to create Complaint from JSON
  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      dateOfIncident: DateTime.parse(json['dateOfIncident'] as String),
      location: json['location'] as String,
      status: json['status'] as String,
      dateSubmitted: DateTime.parse(json['dateSubmitted'] as String),
      attachments: List<String>.from(json['attachments'] as List? ?? []),
      referenceNumber: json['referenceNumber'] as String?,
    );
  }

  /// Convert Complaint to JSON
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'category': category,
    'dateOfIncident': dateOfIncident.toIso8601String(),
    'location': location,
    'status': status,
    'dateSubmitted': dateSubmitted.toIso8601String(),
    'attachments': attachments,
    'referenceNumber': referenceNumber,
  };

  /// Create a copy with modified fields
  Complaint copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    DateTime? dateOfIncident,
    String? location,
    String? status,
    DateTime? dateSubmitted,
    List<String>? attachments,
    String? referenceNumber,
  }) {
    return Complaint(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      dateOfIncident: dateOfIncident ?? this.dateOfIncident,
      location: location ?? this.location,
      status: status ?? this.status,
      dateSubmitted: dateSubmitted ?? this.dateSubmitted,
      attachments: attachments ?? this.attachments,
      referenceNumber: referenceNumber ?? this.referenceNumber,
    );
  }
}
