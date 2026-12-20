class Product {
  const Product({
    required this.id,
    required this.title,
    required this.brand,
    required this.category,
    required this.price,
    required this.mrp,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.galleryUrls,
    required this.sizes,
    required this.colors,
    required this.stock,
    required this.description,
    required this.materials,
    required this.deliveryEstimate,
    this.badge,
    this.isFlashDeal = false,
    this.isFeatured = false,
  });

  final String id;
  final String title;
  final String brand;
  final String category;
  final double price;
  final double mrp;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final List<String> galleryUrls;
  final List<String> sizes;
  final List<String> colors;
  final int stock;
  final String description;
  final String materials;
  final String deliveryEstimate;
  final String? badge;
  final bool isFlashDeal;
  final bool isFeatured;

  int get discountPercent {
    if (mrp <= price || mrp <= 0) return 0;
    return (((mrp - price) / mrp) * 100).round();
  }

  factory Product.fromMap(Map<String, dynamic> map, {String? docId}) {
    return Product(
      id: docId ?? (map['id'] as String? ?? ''),
      title: map['title'] as String? ?? '',
      brand: map['brand'] as String? ?? 'MAISON AURÈLE',
      category: map['category'] as String? ?? 'Atelier',
      price: (map['price'] as num?)?.toDouble() ?? 0,
      mrp: (map['mrp'] as num?)?.toDouble() ?? 0,
      rating: (map['rating'] as num?)?.toDouble() ?? 4.8,
      reviewCount: (map['reviewCount'] as num?)?.toInt() ?? 0,
      imageUrl: map['imageUrl'] as String? ?? '',
      galleryUrls: List<String>.from(map['galleryUrls'] as List? ?? const []),
      sizes: List<String>.from(map['sizes'] as List? ?? const ['One Size']),
      colors: List<String>.from(map['colors'] as List? ?? const ['Noir']),
      stock: (map['stock'] as num?)?.toInt() ?? 10,
      description: map['description'] as String? ?? '',
      materials: map['materials'] as String? ?? 'Full-grain calfskin & brass',
      deliveryEstimate:
          map['deliveryEstimate'] as String? ?? 'Express 2-Day Atelier Courier',
      badge: map['badge'] as String?,
      isFlashDeal: map['isFlashDeal'] as bool? ?? false,
      isFeatured: map['isFeatured'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'brand': brand,
        'category': category,
        'price': price,
        'mrp': mrp,
        'rating': rating,
        'reviewCount': reviewCount,
        'imageUrl': imageUrl,
        'galleryUrls': galleryUrls,
        'sizes': sizes,
        'colors': colors,
        'stock': stock,
        'description': description,
        'materials': materials,
        'deliveryEstimate': deliveryEstimate,
        'badge': badge,
        'isFlashDeal': isFlashDeal,
        'isFeatured': isFeatured,
      };
}
