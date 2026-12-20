import '../models/product.dart';

/// Curated luxury fashion catalog for the Testing Phase.
/// Combines Louis Vuitton-style Maison leather goods & couture with
/// Myntra-style runway fashion and Amazon/Flipkart-style deals & specs.
class CatalogSeedData {
  CatalogSeedData._();

  static const List<String> categories = [
    'All',
    'Leather Goods',
    'Ready-to-Wear',
    'Footwear',
    'Timepieces',
    'Fragrance',
    'Silk & Travel',
  ];

  static const List<Product> products = [
    Product(
      id: 'maison_capucines_noir',
      title: 'Capucines MM Monogram Trunk Bag',
      brand: 'MAISON AURÈLE',
      category: 'Leather Goods',
      price: 4250,
      mrp: 4950,
      rating: 4.9,
      reviewCount: 184,
      imageUrl:
          'https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['PM', 'MM', 'GM'],
      colors: ['Obsidian Noir', 'Cognac', 'Ivory'],
      stock: 7,
      badge: 'ATELIER ICON',
      isFeatured: true,
      description:
          'Hand-stitched Taurillon leather silhouette with signature champagne-gold clasp and structured architectural gussets.',
      materials: '100% Full-Grain Taurillon Calfskin, Brushed Brass Hardware',
      deliveryEstimate: 'Tomorrow by 6 PM • White-Glove Courier',
    ),
    Product(
      id: 'maison_keepall_travel',
      title: 'Voyageur 50 Heritage Weekender',
      brand: 'MAISON AURÈLE',
      category: 'Silk & Travel',
      price: 2680,
      mrp: 3200,
      rating: 4.8,
      reviewCount: 241,
      imageUrl:
          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['45 cm', '50 cm', '55 cm'],
      colors: ['Espresso Monogram', 'Slate'],
      stock: 12,
      badge: 'FLASH DEAL',
      isFlashDeal: true,
      isFeatured: true,
      description:
          'Cabin-approved heritage duffle featuring rolled saddle-leather handles, padlock closure, and detachable shoulder strap.',
      materials: 'Coated Heritage Canvas & Vegetable-Tanned Cowhide Trim',
      deliveryEstimate: 'Express 2-Day Atelier Courier',
    ),
    Product(
      id: 'valmont_trench_couture',
      title: 'Double-Breasted Cashmere Trench',
      brand: 'ATELIER VALMONT',
      category: 'Ready-to-Wear',
      price: 1890,
      mrp: 2450,
      rating: 4.9,
      reviewCount: 96,
      imageUrl:
          'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      colors: ['Sandstone', 'Noir', 'Camel'],
      stock: 9,
      badge: 'RUNWAY 26',
      isFlashDeal: true,
      isFeatured: true,
      description:
          'Tailored Parisian overcoat cut from double-faced brushed cashmere with horn buttons and silk-twill storm lining.',
      materials: '90% Mongolian Cashmere, 10% Mulberry Silk Lining',
      deliveryEstimate: 'Express 2-Day Atelier Courier',
    ),
    Product(
      id: 'luxe_chelsea_boot',
      title: 'Vendôme Sculpted Leather Chelsea Boot',
      brand: 'MAISON AURÈLE',
      category: 'Footwear',
      price: 1120,
      mrp: 1380,
      rating: 4.7,
      reviewCount: 152,
      imageUrl:
          'https://images.unsplash.com/photo-1638247025967-b4e38f787b76?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1638247025967-b4e38f787b76?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['EU 39', 'EU 40', 'EU 41', 'EU 42', 'EU 43'],
      colors: ['Obsidian', 'Mahogany'],
      stock: 15,
      badge: 'LIMITED',
      description:
          'Goodyear-welted ankle boot with hand-burnished box calfskin upper and stacked leather-rubber outsole.',
      materials: 'Italian Box Calfskin, Blake-Welted Leather Sole',
      deliveryEstimate: 'Tomorrow by 6 PM • Priority',
    ),
    Product(
      id: 'chronographe_tambour',
      title: 'Tambour Automatic Champagne Dial 40mm',
      brand: 'HORLOGERIE GENÈVE',
      category: 'Timepieces',
      price: 5400,
      mrp: 6200,
      rating: 5.0,
      reviewCount: 63,
      imageUrl:
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['40 mm'],
      colors: ['Champagne Gold', 'Obsidian Steel'],
      stock: 4,
      badge: 'HAUTE HORLOGERIE',
      isFeatured: true,
      description:
          'Swiss automatic caliber with 72-hour power reserve, sunray champagne dial, and quick-release alligator strap.',
      materials: '18K Rose Gold Plated Case, Sapphire Crystal',
      deliveryEstimate: 'Armored Insured Delivery • 2 Days',
    ),
    Product(
      id: 'oud_imperial_parfum',
      title: 'Oud Impérial Extrait de Parfum 100ml',
      brand: 'PARFUMS DE GRASSE',
      category: 'Fragrance',
      price: 340,
      mrp: 410,
      rating: 4.9,
      reviewCount: 312,
      imageUrl:
          'https://images.unsplash.com/photo-1541643600914-78b084683601?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1541643600914-78b084683601?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['50 ml', '100 ml'],
      colors: ['Amber Reserve'],
      stock: 28,
      badge: 'BESTSELLER',
      isFlashDeal: true,
      description:
          'Smoky Laotian oud layered with saffron, Damask rose, and warm labdanum in a refillable apothecary flacon.',
      materials: '32% Extrait Concentration, Hand-Blown Crystal',
      deliveryEstimate: 'Same-Day Express Eligible',
    ),
    Product(
      id: 'silk_carre_stole',
      title: 'Grand Palais 90cm Silk Twill Carré',
      brand: 'MAISON AURÈLE',
      category: 'Silk & Travel',
      price: 495,
      mrp: 580,
      rating: 4.8,
      reviewCount: 118,
      imageUrl:
          'https://images.unsplash.com/photo-1601924994987-69e26d50dc26?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1601924994987-69e26d50dc26?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['90 x 90 cm'],
      colors: ['Ivory & Gold', 'Bordeaux'],
      stock: 22,
      description:
          'Hand-rolled edges on 18-momme Lyon silk twill printed with architectural monogram motifs.',
      materials: '100% Lyon Mulberry Silk',
      deliveryEstimate: 'Express 2-Day Atelier Courier',
    ),
    Product(
      id: 'couture_silk_blazer',
      title: 'Riviera Tailored Satin-Lapel Blazer',
      brand: 'ATELIER VALMONT',
      category: 'Ready-to-Wear',
      price: 1450,
      mrp: 1950,
      rating: 4.7,
      reviewCount: 74,
      imageUrl:
          'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['S', 'M', 'L', 'XL'],
      colors: ['Midnight Ink', 'Ivory'],
      stock: 11,
      badge: '26% OFF',
      isFlashDeal: true,
      description:
          'Sharp Savile-meets-Paris evening blazer with silk grosgrain peak lapels and half-canvas construction.',
      materials: 'Super 150s Virgin Wool & Silk Satin',
      deliveryEstimate: 'Express 2-Day Atelier Courier',
    ),
    Product(
      id: 'riviera_sneaker',
      title: 'Monogram Low-Top Calfskin Trainer',
      brand: 'MAISON AURÈLE',
      category: 'Footwear',
      price: 890,
      mrp: 1050,
      rating: 4.8,
      reviewCount: 205,
      imageUrl:
          'https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['EU 38', 'EU 40', 'EU 41', 'EU 42', 'EU 44'],
      colors: ['Chalk White', 'Noir Gold'],
      stock: 19,
      description:
          'Minimalist court sneaker crafted in supple calfskin with embossed heel tab and cushioned memory footbed.',
      materials: 'Supple Calfskin, Natural Rubber Cup Sole',
      deliveryEstimate: 'Tomorrow by 6 PM • Priority',
    ),
    Product(
      id: 'alma_mini_tote',
      title: 'Alma Nano Epi-Grained Crossbody',
      brand: 'MAISON AURÈLE',
      category: 'Leather Goods',
      price: 2150,
      mrp: 2490,
      rating: 4.9,
      reviewCount: 164,
      imageUrl:
          'https://images.unsplash.com/photo-1591561954557-26941169b49e?auto=format&fit=crop&w=900&q=80',
      galleryUrls: [
        'https://images.unsplash.com/photo-1591561954557-26941169b49e?auto=format&fit=crop&w=900&q=80',
      ],
      sizes: ['Nano', 'BB'],
      colors: ['Champagne', 'Crimson', 'Noir'],
      stock: 6,
      badge: 'NEW ARRIVAL',
      description:
          'Structured dome silhouette in signature textured leather with double-zip opening and gold-tone key bell.',
      materials: 'Epi-Grained Cowhide & Microfiber Suede Lining',
      deliveryEstimate: 'Express 2-Day Atelier Courier',
    ),
  ];
}
