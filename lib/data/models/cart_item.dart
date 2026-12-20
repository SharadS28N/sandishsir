class CartItem {
  const CartItem({
    required this.id,
    required this.productId,
    required this.title,
    required this.brand,
    required this.imageUrl,
    required this.unitPrice,
    required this.mrp,
    required this.selectedSize,
    required this.selectedColor,
    required this.quantity,
  });

  final String id;
  final String productId;
  final String title;
  final String brand;
  final String imageUrl;
  final double unitPrice;
  final double mrp;
  final String selectedSize;
  final String selectedColor;
  final int quantity;

  double get lineTotal => unitPrice * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      id: id,
      productId: productId,
      title: title,
      brand: brand,
      imageUrl: imageUrl,
      unitPrice: unitPrice,
      mrp: mrp,
      selectedSize: selectedSize,
      selectedColor: selectedColor,
      quantity: quantity ?? this.quantity,
    );
  }

  factory CartItem.fromMap(Map<String, dynamic> map, {String? docId}) {
    return CartItem(
      id: docId ?? (map['id'] as String? ?? ''),
      productId: map['productId'] as String? ?? '',
      title: map['title'] as String? ?? '',
      brand: map['brand'] as String? ?? '',
      imageUrl: map['imageUrl'] as String? ?? '',
      unitPrice: (map['unitPrice'] as num?)?.toDouble() ?? 0,
      mrp: (map['mrp'] as num?)?.toDouble() ?? 0,
      selectedSize: map['selectedSize'] as String? ?? 'One Size',
      selectedColor: map['selectedColor'] as String? ?? 'Noir',
      quantity: (map['quantity'] as num?)?.toInt() ?? 1,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'productId': productId,
        'title': title,
        'brand': brand,
        'imageUrl': imageUrl,
        'unitPrice': unitPrice,
        'mrp': mrp,
        'selectedSize': selectedSize,
        'selectedColor': selectedColor,
        'quantity': quantity,
      };
}
