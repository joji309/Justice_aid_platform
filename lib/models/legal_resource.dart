/// Legal Resource Model - Represents legal aid centers, helplines, etc.
class LegalResource {
  final String id;
  final String name;
  final String type; // 'Legal Aid Center', 'Helpline', 'Government Office'
  final String description;
  final String location;
  final String phone;
  final String? email;
  final String? website;
  final String? timings;
  final bool isGovernment;

  LegalResource({
    required this.id,
    required this.name,
    required this.type,
    required this.description,
    required this.location,
    required this.phone,
    this.email,
    this.website,
    this.timings,
    required this.isGovernment,
  });

  factory LegalResource.fromJson(Map<String, dynamic> json) {
    return LegalResource(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      description: json['description'] as String,
      location: json['location'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String?,
      website: json['website'] as String?,
      timings: json['timings'] as String?,
      isGovernment: json['isGovernment'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'type': type,
    'description': description,
    'location': location,
    'phone': phone,
    'email': email,
    'website': website,
    'timings': timings,
    'isGovernment': isGovernment,
  };
}

/// Legal Right Model - Represents fundamental rights and laws
class LegalRight {
  final String id;
  final String title;
  final String description;
  final String category; // 'Constitutional Right', 'Labor Right', 'Consumer Right', etc.
  final String? applicableAct;
  final String? indianLawLink;
  final List<String> steps; // Steps to exercise this right

  LegalRight({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.applicableAct,
    this.indianLawLink,
    required this.steps,
  });

  factory LegalRight.fromJson(Map<String, dynamic> json) {
    return LegalRight(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      applicableAct: json['applicableAct'] as String?,
      indianLawLink: json['indianLawLink'] as String?,
      steps: List<String>.from(json['steps'] as List? ?? []),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'category': category,
    'applicableAct': applicableAct,
    'indianLawLink': indianLawLink,
    'steps': steps,
  };
}
