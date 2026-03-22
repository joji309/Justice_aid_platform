/// Legal Lawyer Model - Represents a legal professional
class Lawyer {
  final String id;
  final String name;
  final String specialization; // e.g., 'Corporate Law', 'Criminal Law', 'Labor Law'
  final String location;
  final String phone;
  final String email;
  final double rating;
  final int experience; // years
  final String? about;
  final List<String>? languages;
  final double? consultationFee; // in INR
  final bool offersFreeConsultation;

  Lawyer({
    required this.id,
    required this.name,
    required this.specialization,
    required this.location,
    required this.phone,
    required this.email,
    required this.rating,
    required this.experience,
    this.about,
    this.languages,
    this.consultationFee,
    required this.offersFreeConsultation,
  });

  factory Lawyer.fromJson(Map<String, dynamic> json) {
    return Lawyer(
      id: json['id'] as String,
      name: json['name'] as String,
      specialization: json['specialization'] as String,
      location: json['location'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      rating: (json['rating'] as num).toDouble(),
      experience: json['experience'] as int,
      about: json['about'] as String?,
      languages: List<String>.from(json['languages'] as List? ?? []),
      consultationFee: (json['consultationFee'] as num?)?.toDouble(),
      offersFreeConsultation: json['offersFreeConsultation'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'specialization': specialization,
    'location': location,
    'phone': phone,
    'email': email,
    'rating': rating,
    'experience': experience,
    'about': about,
    'languages': languages,
    'consultationFee': consultationFee,
    'offersFreeConsultation': offersFreeConsultation,
  };
}
