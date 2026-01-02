/// Model class for Dental Tips
/// Represents a single dental health tip with all its properties
class DentalTip {
  final int id;
  final String title;
  final String description;
  final String icon;
  final String category;
  final String details;

  DentalTip({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.category,
    required this.details,
  });

  /// Factory constructor to create DentalTip from JSON
  factory DentalTip.fromJson(Map<String, dynamic> json) {
    return DentalTip(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      category: json['category'] as String,
      details: json['details'] as String,
    );
  }

  /// Convert DentalTip to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon': icon,
      'category': category,
      'details': details,
    };
  }
}
