/// Represents the virtual pet displayed in the app.
class Pet {
  const Pet({required this.id, this.name, this.imageUrl, this.imagePreviewUrl});

  /// Creates a pet from a JSON-compatible map.
  factory Pet.fromJson(Map<String, dynamic> json) {
    return Pet(
      id: json['id'] as String,
      name: json['name']?.toString(),
      imageUrl: json['imageUrl']?.toString(),
      imagePreviewUrl: json['imagePreviewUrl']?.toString(),
    );
  }

  final String id;
  final String? name;
  final String? imageUrl;
  final String? imagePreviewUrl;

  /// Converts this pet to a JSON-compatible map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'imagePreviewUrl': imagePreviewUrl,
    };
  }
}
