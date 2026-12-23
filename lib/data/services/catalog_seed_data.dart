import '../models/product.dart';

/// Nepalese cultural catalog featuring traditional crafts, pashmina, thangka art,
/// and Himalayan-inspired designs. Combines elements of Newari craftsmanship,
/// Himalayan heritage, and Kathmandu Valley artistry.
class CatalogSeedData {
  CatalogSeedData._();

  static const List<String> categories = [
    'All',
    'Pashmina & Shawls',
    'Thangka Art',
    'Wood Carving',
    'Jewelry & Silver',
    'Paper & Prayer',
    'Books & Maps',
  ];

  static const List<Product> products = [
    Product(
      id: 'pasmina_shawl_1',
      title: 'Kashmiri Pashmina Shawl',
      brand: 'HIMALAYA HANDICRAFTS',
      category: 'Pashmina & Shawls',
      price: 3250,
      mrp: 4500,
      rating: 4.9,
      reviewCount: 89,
      imageUrl:
          'https://images.unsplash.com/photo-1609650030393-3c8f372e31b8?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1609650030393-3c8f372e31b8?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1587605967524-723d95c41913?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['One Size'],
      colors: ['Cream', 'Grey', 'Deep Blue'],
      stock: 12,
      badge: 'HANDWOVEN',
      description:
          'Hand-loomed Kashmiri pashmina from Ladakh sheep wool, soft as clouds, warm as the Himalayas.',
      materials: '100% Pure Ladakhi Pashmina Wool',
      deliveryEstimate: 'Express 3-Day Kathmandu Courier',
    ),
    Product(
      id: 'thangka_buddha',
      title: 'Green Tara Thangka Painting',
      brand: 'KATHMANDU ARTIST',
      category: 'Thangka Art',
      price: 890,
      mrp: 1200,
      rating: 4.9,
      reviewCount: 156,
      imageUrl:
          'https://images.unsplash.com/photo-1509395176808-52976c76ffba?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1509395176808-52976c76ffba?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1608531006894-171418767622?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['50cm', '70cm', '90cm'],
      colors: ['Natural Ochre'],
      stock: 8,
      badge: 'MUSEUM QUALITY',
      description:
          'Traditional thangka painted by 5th generation Newari artists using natural mineral pigments on cotton canvas.',
      materials: 'Natural Mineral Pigments, Cotton Canvas, Organic Adhesives',
      deliveryEstimate: 'Express 5-Day Worldwide',
    ),
    Product(
      id: 'wood_carving_lion',
      title: 'Newari Lion Door Knocker',
      brand: 'BHAKTAPUR CRAFTS',
      category: 'Wood Carving',
      price: 450,
      mrp: 650,
      rating: 4.7,
      reviewCount: 43,
      imageUrl:
          'https://images.unsplash.com/photo-1581091011053-9d0d2b086e2f?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1581091011053-9d0d2b086e2f?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1608531006894-171418767622?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['Standard'],
      colors: ['Teak Wood'],
      stock: 25,
      badge: 'TRADITIONAL',
      description:
          'Hand-carved Newari lion door knocker from centuries-old woodworking techniques, symbolizing protection.',
      materials: 'Seasoned Teak Wood, Natural Lacquer',
      deliveryEstimate: 'Express 7-Day Kathmandu',
    ),
    Product(
      id: 'silver_pendant',
      title: 'Silver Karuṇā Pendant',
      brand: 'KUMARI SILVER',
      category: 'Jewelry & Silver',
      price: 1850,
      mrp: 2400,
      rating: 4.8,
      reviewCount: 67,
      imageUrl:
          'https://images.unsplash.com/photo-1515562141207-73280f0d79e4?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1515562141207-73280f0d79e4?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1558655169-5e6c7c616e8e?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['One Size'],
      colors: ['Polished Silver', 'Oxidized'],
      stock: 15,
      badge: 'LIMITED EDITION',
      description:
          'Handcrafted silver pendant featuring the Karuṇā symbol, blessed by Buddhist monks.',
      materials: '92.5% Sterling Silver, Hand-engraved',
      deliveryEstimate: 'Express 4-Day Kathmandu',
    ),
    Product(
      id: 'prayer_flags',
      title: '5-Color Prayer Flag Set',
      brand: 'KATHMANDU SPIRITUAL',
      category: 'Paper & Prayer',
      price: 380,
      mrp: 520,
      rating: 4.8,
      reviewCount: 234,
      imageUrl:
          'https://images.unsplash.com/photo-1503671575390-4a02e3b2e47e?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1503671575390-4a02e3b2e47e?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1572516799530-e6c08e3c0e8e?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['Standard 2m'],
      colors: ['5 Colors: Blue, White, Red, Green, Yellow'],
      stock: 50,
      badge: 'BLESSED',
      description:
          'Traditional prayer flags that carry prayers and mantras on the wind, bringing peace and compassion.',
      materials: 'Cotton Fabric, Natural Dyes, Wooden Poles',
      deliveryEstimate: 'Express 2-Day Kathmandu',
    ),
    Product(
      id: 'himalaya_map',
      title: 'Himalayan Map Print',
      brand: 'VALLEY DESIGNS',
      category: 'Books & Maps',
      price: 650,
      mrp: 850,
      rating: 4.6,
      reviewCount: 31,
      imageUrl:
          'https://images.unsplash.com/photo-1591055068030-b4f6a7c0e086?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1591055068030-b4f6a7c0e086?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1608531006894-171418767622?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['A3', 'A2', 'A1'],
      colors: ['Matte Black Frame', 'Natural Wood'],
      stock: 30,
      badge: 'BESTSELLER',
      description:
          'Detailed Himalayan map showcasing the eight-thousanders, glaciers, and cultural landmarks of Nepal.',
      materials: 'Archival Paper, Acid-Free Ink, Optional Frame',
      deliveryEstimate: 'Express 5-Day Worldwide',
    ),
  ];
}