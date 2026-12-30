import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../data/services/catalog_seed_data.dart';
import '../../viewmodels/catalog_viewmodel.dart';
import '../widgets/luxury_product_card.dart';

class CollectionsScreen extends StatelessWidget {
  const CollectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogViewModel>();
    final items = catalog.filteredProducts;

    return Column(
      children: [
        AppBar(
          title: const Text('EXPLORE'),
          actions: [
            IconButton(
              tooltip: 'Sort',
              onPressed: () => _showSortSheet(context, catalog),
              icon: const Icon(Icons.swap_vert_rounded),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
          child: TextField(
            onChanged: catalog.setSearchQuery,
            decoration: InputDecoration(
              hintText: 'Search bags, couture, timepieces, brands...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: catalog.searchQuery.isNotEmpty
                  ? IconButton(
                      onPressed: () => catalog.setSearchQuery(''),
                      icon: const Icon(Icons.close_rounded),
                    )
                  : null,
            ),
          ),
        ),
        SizedBox(
          height: 40,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: CatalogSeedData.categories.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final cat = CatalogSeedData.categories[index];
              final selected = catalog.selectedCategory == cat;
              return ChoiceChip(
                label: Text(cat),
                selected: selected,
                onSelected: (_) => catalog.setCategory(cat),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Row(
            children: [
              FilterChip(
                label: const Text('Flash Deals'),
                selected: catalog.flashDealsOnly,
                onSelected: catalog.toggleFlashDealsOnly,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: catalog.brands.map((brand) {
                      final selected = catalog.selectedBrand == brand;
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: ChoiceChip(
                          label: Text(brand),
                          selected: selected,
                          onSelected: (_) => catalog.setBrand(brand),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${items.length} pieces • ${catalog.sort.label}',
                style: const TextStyle(color: LuxuryTheme.taupe, fontSize: 12),
              ),
              if (catalog.selectedCategory != 'All' ||
                  catalog.selectedBrand != 'All Brands' ||
                  catalog.flashDealsOnly ||
                  catalog.searchQuery.isNotEmpty)
                TextButton(
                  onPressed: catalog.resetFilters,
                  child: const Text('Reset'),
                ),
            ],
          ),
        ),
        Expanded(
          child: items.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.search_off_rounded,
                        size: 48,
                        color: LuxuryTheme.taupe,
                      ),
                      const SizedBox(height: 10),
                      const Text('No pieces match your current filters.'),
                      const SizedBox(height: 10),
                      OutlinedButton(
                        onPressed: catalog.resetFilters,
                        child: const Text('Reset Filters'),
                      ),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.66,
                  ),
                  itemBuilder: (_, index) =>
                      LuxuryProductCard(product: items[index]),
                ),
        ),
      ],
    );
  }

  void _showSortSheet(BuildContext context, CatalogViewModel catalog) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: LuxuryTheme.charcoal,
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Sort Collection',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
              ),
              ...CatalogSort.values.map(
                (sort) => ListTile(
                  title: Text(sort.label),
                  trailing: catalog.sort == sort
                      ? const Icon(Icons.check_rounded, color: LuxuryTheme.champagneGold)
                      : null,
                  onTap: () {
                    catalog.setSort(sort);
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
