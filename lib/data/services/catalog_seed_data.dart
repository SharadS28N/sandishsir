import '../models/product.dart';

/// Curated Nepalese artisan catalog featuring handcrafted lamps, pashmina,
/// thangka art, Newari wood & brass crafts, silver jewelry, and prayer goods.
/// Priced in Nepalese Rupees (NPR) with reliable Unsplash internet imagery.
class CatalogSeedData {
  CatalogSeedData._();

  static const List<String> categories = [
    'All',
    'Lamps & Brass',
    'Pashmina & Shawls',
    'Thangka Art',
    'Wood Carving',
    'Jewelry & Silver',
    'Prayer & Decor',
  ];

  static const List<Product> products = [
    Product(
      id: 'lumie_brass_lamp',
      title: 'Patan Brass Lantern',
      brand: 'HIMALAYA ATELIER',
      category: 'Lamps & Brass',
      price: 4850,
      mrp: 6200,
      rating: 4.9,
      reviewCount: 124,
      imageUrl:
          'https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['Small', 'Medium', 'Tall'],
      colors: ['Obsidian Brass', 'Warm Bronze'],
      stock: 10,
      badge: 'SIGNATURE',
      isFlashDeal: true,
      isFeatured: true,
      description:
          'Portable handcrafted lantern inspired by Patan courtyard brasswork. Tempered smoked glass creates a warm, diffused ambient glow for cozy Kathmandu evenings.',
      materials: 'Hand-spun Patan Brass & Tempered Glass',
      deliveryEstimate: 'Express 2-Day Kathmandu Valley',
    ),
    Product(
      id: 'quiet_beam_lamp',
      title: 'Mustang Orbit Lamp',
      brand: 'HIMALAYA ATELIER',
      category: 'Lamps & Brass',
      price: 3600,
      mrp: 4500,
      rating: 4.8,
      reviewCount: 78,
      imageUrl:
          'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['Standard'],
      colors: ['Matte Black', 'Champagne'],
      stock: 14,
      badge: 'NEW',
      isFlashDeal: true,
      isFeatured: true,
      description:
          'Minimalist ambient table lamp echoing the stark silhouettes of Upper Mustang. Soft halo illumination with rechargeable battery.',
      materials: 'Anodized Aluminum & Smoked Glass',
      deliveryEstimate: 'Express 2-Day Kathmandu Valley',
    ),
    Product(
      id: 'pashmina_shawl_1',
      title: 'Kashmiri Pashmina Shawl',
      brand: 'HIMALAYA HANDICRAFTS',
      category: 'Pashmina & Shawls',
      price: 6500,
      mrp: 8500,
      rating: 4.9,
      reviewCount: 89,
      imageUrl:
          'https://images.unsplash.com/photo-1601924994987-69e26d50dc26?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1601924994987-69e26d50dc26?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['One Size'],
      colors: ['Sand Ivory', 'Charcoal', 'Obsidian'],
      stock: 12,
      badge: 'HANDWOVEN',
      isFeatured: true,
      description:
          'Hand-loomed Nepali pashmina spun from fine Himalayan goat wool—featherlight, breathable, and exceptionally warm.',
      materials: '100% Pure Himalayan Pashmina Wool',
      deliveryEstimate: 'Express 3-Day Kathmandu Courier',
    ),
    Product(
      id: 'thangka_buddha',
      title: 'Green Tara Thangka',
      brand: 'KATHMANDU ARTIST',
      category: 'Thangka Art',
      price: 9200,
      mrp: 11500,
      rating: 4.9,
      reviewCount: 156,
      imageUrl:
          'https://images.unsplash.com/photo-1544735716-392fe2489ffa?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1544735716-392fe2489ffa?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['50cm', '70cm', '90cm'],
      colors: ['Gold Leaf', 'Natural Ochre'],
      stock: 8,
      badge: 'MUSEUM QUALITY',
      isFeatured: true,
      description:
          'Traditional thangka painted by 5th-generation Newari masters using ground mineral pigments and 24K gold leaf on hand-stretched cotton.',
      materials: 'Mineral Pigments, Cotton Canvas, Gold Leaf',
      deliveryEstimate: 'Insured 4-Day Nepal Delivery',
    ),
    Product(
      id: 'wood_carving_lion',
      title: 'Newari Carved Accent',
      brand: 'BHAKTAPUR CRAFTS',
      category: 'Wood Carving',
      price: 3400,
      mrp: 4200,
      rating: 4.7,
      reviewCount: 43,
      imageUrl:
          'https://images.unsplash.com/photo-1582582621959-48d27397dc69?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1582582621959-48d27397dc69?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['Standard', 'Large'],
      colors: ['Smoked Teak', 'Dark Walnut'],
      stock: 20,
      badge: 'HERITAGE',
      description:
          'Hand-carved in Bhaktapur using centuries-old Newari chiseling techniques, finished with natural beeswax oil.',
      materials: 'Seasoned Nepali Teak Wood',
      deliveryEstimate: 'Express 3-Day Valley Courier',
    ),
    Product(
      id: 'silver_pendant',
      title: 'Silver Karuṇā Pendant',
      brand: 'KUMARI SILVER',
      category: 'Jewelry & Silver',
      price: 2950,
      mrp: 3800,
      rating: 4.8,
      reviewCount: 67,
      imageUrl:
          'https://images.unsplash.com/photo-1515562141207-7a88fb7ce338?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1515562141207-7a88fb7ce338?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['One Size'],
      colors: ['Oxidized Silver', 'Polished Silver'],
      stock: 15,
      badge: 'LIMITED',
      isFlashDeal: true,
      description:
          'Handcrafted 92.5% sterling silver pendant engraved by Patan silversmiths with the timeless Karuṇā motif.',
      materials: '92.5% Sterling Silver, Hand-engraved',
      deliveryEstimate: 'Express 2-Day Kathmandu Courier',
    ),
    Product(
      id: 'singing_bowl',
      title: 'Handmade Singing Bowl',
      brand: 'BOUDHA ARTISANS',
      category: 'Prayer & Decor',
      price: 4200,
      mrp: 5200,
      rating: 4.9,
      reviewCount: 201,
      imageUrl:
          'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['15cm', '20cm'],
      colors: ['Antique Bronze', 'Dark Patina'],
      stock: 18,
      badge: 'BESTSELLER',
      description:
          'Seven-metal hand-hammered Himalayan singing bowl producing rich harmonic overtones for meditation and calm spaces.',
      materials: 'Seven-Metal Alloy, Wooden Striker, Silk Cushion',
      deliveryEstimate: 'Express 2-Day Kathmandu Valley',
    ),
    Product(
      id: 'prayer_flags',
      title: 'Cotton Prayer Flag Set',
      brand: 'KATHMANDU SPIRITUAL',
      category: 'Prayer & Decor',
      price: 950,
      mrp: 1300,
      rating: 4.8,
      reviewCount: 234,
      imageUrl:
          'https://images.unsplash.com/photo-1486911278844-a81c5267e227?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1486911278844-a81c5267e227?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['2m', '4m'],
      colors: ['5 Traditional Colors'],
      stock: 50,
      badge: 'BLESSED',
      description:
          'Woodblock-printed cotton prayer flags crafted near Boudhanath Stupa to carry peace and goodwill on the wind.',
      materials: 'Natural Cotton & Botanical Dyes',
      deliveryEstimate: 'Same-Day Kathmandu Delivery',
    ),
  ];
}
