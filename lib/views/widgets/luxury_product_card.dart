import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/nepali_theme.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/models/product.dart';
import '../../viewmodels/wishlist_viewmodel.dart';
import '../catalog/product_detail_screen.dart';

class LuxuryNetworkImage extends StatelessWidget {
  const LuxuryNetworkImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.monogram = 'MA',
  });

  final String url;
  final BoxFit fit;
  final String monogram;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return _fallback();
    return Image.network(
      url,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          color: NepaliTheme.peaceWhite,
          child: const Center(
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 1.6,
                color: NepaliTheme.nepaliGold,
              ),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => _fallback(),
    );
  }

  Widget _fallback() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [NepaliTheme.deepSlate, NepaliTheme.bhrikutiRed],
        ),
      ),
      child: Center(
        child: Text(
          monogram,
          style: const TextStyle(
            color: NepaliTheme.nepaliGold,
            fontSize: 24,
            fontWeight: FontWeight.w700,
            letterSpacing: 4,
          ),
        ),
      ),
    );
  }
}

class LuxuryProductCard extends StatelessWidget {
  const LuxuryProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistViewModel>();
    final saved = wishlist.isSaved(product.id);
    final discount = product.discountPercent;

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: NepaliTheme.peaceWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border(color: NepaliTheme.border, width: 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  LuxuryNetworkImage(url: product.imageUrl),
                  if (product.badge != null)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: product.isFlashDeal
                              ? NepaliTheme.bhrikutiRed
                              : NepaliTheme.nepaliGold.withValues(alpha: 0.88),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          product.badge!,
                          style: const TextStyle(
                            color: NepaliTheme.peaceWhite,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Material(
                      color: NepaliTheme.peaceWhite.withValues(alpha: 0.92),
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => wishlist.toggle(product.id),
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            saved
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            size: 18,
                            color: saved
                                ? NepaliTheme.bhrikutiRed
                                : NepaliTheme.obsidian,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          product.brand,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: NepaliTheme.bhrikutiRed,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.star_rounded,
                        size: 13,
                        color: NepaliTheme.nepaliGold,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        product.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.25,
                      color: NepaliTheme.bhrikutiRed,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        CurrencyFormatter.formatNpr(product.price),
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: NepaliTheme.bhrikutiRed,
                        ),
                      ),
                      if (discount > 0) ...[
                        const SizedBox(width: 6),
                        Text(
                          CurrencyFormatter.formatNpr(product.mrp),
                          style: const TextStyle(
                            fontSize: 11,
                            color: NepaliTheme.monasteryGray,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '-$discount%',
                          style: const TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: NepaliTheme.nepaliGold,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}