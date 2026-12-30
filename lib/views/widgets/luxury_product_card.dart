import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/models/product.dart';
import '../../viewmodels/wishlist_viewmodel.dart';
import '../catalog/product_detail_screen.dart';

class LuxuryNetworkImage extends StatelessWidget {
  const LuxuryNetworkImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.monogram = 'HA',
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
          color: LuxuryTheme.cardDark,
          child: const Center(
            child: SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 1.4,
                color: LuxuryTheme.champagneGold,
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
        gradient: RadialGradient(
          center: Alignment(0, -0.15),
          radius: 0.9,
          colors: [Color(0xFF332B21), LuxuryTheme.cardDark],
        ),
      ),
      child: Center(
        child: Text(
          monogram,
          style: const TextStyle(
            color: LuxuryTheme.champagneGold,
            fontSize: 22,
            fontWeight: FontWeight.w300,
            letterSpacing: 5,
          ),
        ),
      ),
    );
  }
}

/// Top minimalist header matching the reference design:
/// left icon button, centered brand wordmark, right shopping bag with gold badge.
class AtelierHeader extends StatelessWidget {
  const AtelierHeader({
    super.key,
    required this.cartCount,
    this.onLeadingTap,
    this.leadingIcon = Icons.notes_rounded,
    this.onBagTap,
    this.brandName = 'Himalaya',
  });

  final int cartCount;
  final VoidCallback? onLeadingTap;
  final IconData leadingIcon;
  final VoidCallback? onBagTap;
  final String brandName;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          IconButton(
            onPressed: onLeadingTap,
            icon: Icon(leadingIcon, color: LuxuryTheme.ivory, size: 22),
          ),
          Expanded(
            child: Text(
              brandName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: LuxuryTheme.ivory,
                fontSize: 15,
                fontWeight: FontWeight.w400,
                letterSpacing: 1.1,
              ),
            ),
          ),
          InkWell(
            onTap: onBagTap,
            borderRadius: BorderRadius.circular(24),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.shopping_bag_outlined,
                    color: LuxuryTheme.ivory,
                    size: 22,
                  ),
                  if (cartCount > 0)
                    Positioned(
                      top: -4,
                      left: -7,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        decoration: const BoxDecoration(
                          color: LuxuryTheme.champagneGold,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '$cartCount',
                          style: const TextStyle(
                            color: LuxuryTheme.obsidian,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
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
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [LuxuryTheme.cardElevated, LuxuryTheme.cardDark],
          ),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: LuxuryTheme.border),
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
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.45),
                        ],
                      ),
                    ),
                  ),
                  if (product.badge != null)
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: LuxuryTheme.obsidian.withValues(alpha: 0.78),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: LuxuryTheme.champagneGold.withValues(
                              alpha: 0.45,
                            ),
                          ),
                        ),
                        child: Text(
                          product.badge!,
                          style: const TextStyle(
                            color: LuxuryTheme.champagneGold,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Material(
                      color: LuxuryTheme.obsidian.withValues(alpha: 0.72),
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
                            size: 16,
                            color: saved
                                ? LuxuryTheme.champagneGold
                                : LuxuryTheme.warmCream,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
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
                            color: LuxuryTheme.mutedGold,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.star_rounded,
                        size: 12,
                        color: LuxuryTheme.champagneGold,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        product.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: LuxuryTheme.warmCream,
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
                      fontWeight: FontWeight.w500,
                      height: 1.25,
                      color: LuxuryTheme.ivory,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Flexible(
                        child: Text(
                          CurrencyFormatter.formatNpr(product.price),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: LuxuryTheme.champagneGold,
                          ),
                        ),
                      ),
                      if (discount > 0) ...[
                        const SizedBox(width: 5),
                        Text(
                          '-$discount%',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: LuxuryTheme.emerald,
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
