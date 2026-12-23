import 'package:classwork/data/models/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Product Model', () {
    final testProduct = Product(
      id: 'test-id',
      title: 'Test Product',
      brand: 'Test Brand',
      category: 'Test Category',
      price: 1500,
      mrp: 2000,
      rating: 4.5,
      reviewCount: 30,
      imageUrl: 'https://example.com/image.jpg',
      galleryUrls: ['https://example.com/image1.jpg'],
      sizes: ['S', 'M', 'L'],
      colors: ['Red', 'Blue'],
      stock: 10,
      description: 'Test description',
      materials: 'Test materials',
      deliveryEstimate: '2 days',
      badge: 'NEW',
      isFlashDeal: true,
      isFeatured: false,
    );

    test('product has correct id', () {
      expect(testProduct.id, 'test-id');
    });

    test('product has correct title', () {
      expect(testProduct.title, 'Test Product');
    });

    test('product has correct price and mrp', () {
      expect(testProduct.price, 1500);
      expect(testProduct.mrp, 2000);
    });

    test('product discount calculation', () {
      // discount = ((mrp - price) / mrp) * 100
      // = ((2000 - 1500) / 2000) * 100 = (500 / 2000) * 100 = 25
      expect(testProduct.discountPercent, 25);
    });

    test('product with no discount returns 0', () {
      final noDiscountProduct = Product(
        id: 'no-discount',
        title: 'No Discount',
        brand: 'Brand',
        category: 'Cat',
        price: 100,
        mrp: 100, // Same as price
        rating: 4.0,
        reviewCount: 0,
        imageUrl: '',
        galleryUrls: [],
        sizes: ['S'],
        colors: ['Red'],
        stock: 5,
        description: '',
        materials: '',
        deliveryEstimate: '1 day',
      );
      expect(noDiscountProduct.discountPercent, 0);
    });

    test('product fromMap and toMap round-trip', () {
      final map = testProduct.toMap();
      final roundTrip = Product.fromMap(map, docId: testProduct.id);

      expect(roundTrip.id, testProduct.id);
      expect(roundTrip.title, testProduct.title);
      expect(roundTrip.price, testProduct.price);
      expect(roundTrip.mrp, testProduct.mrp);
      expect(roundTrip.discountPercent, testProduct.discountPercent);
      expect(roundTrip.badge, testProduct.badge);
      expect(roundTrip.isFlashDeal, testProduct.isFlashDeal);
    });
  });
}