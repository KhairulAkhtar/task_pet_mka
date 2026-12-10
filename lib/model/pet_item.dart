/// Represents an item that can be purchased for the pet.
class PetItem {
  const PetItem({required this.id, this.name, this.price});

  /// Creates a pet item from a JSON-compatible map.
  factory PetItem.fromJson(Map<String, dynamic> json) {
    return PetItem(
      id: json['id'] as String,
      name: json['name']?.toString(),
      price: int.tryParse(json['price']?.toString() ?? '0') ?? 0,
    );
  }

  final String id;
  final String? name;
  final int? price;

  /// Converts this pet item to a JSON-compatible map.
  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'price': price};
  }
}
