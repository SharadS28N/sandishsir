import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../../viewmodels/order_viewmodel.dart';
import '../../viewmodels/wishlist_viewmodel.dart';
import '../cart/cart_screen.dart';
import '../catalog/collections_screen.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';
import '../wishlist/wishlist_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final uid = context.watch<AuthViewModel>().user?.uid;
    context.read<CartViewModel>().bindUser(uid);
    context.read<WishlistViewModel>().bindUser(uid);
    context.read<OrderViewModel>().bindUser(uid);
  }

  @override
  Widget build(BuildContext context) {
    final cartCount = context.watch<CartViewModel>().totalCount;
    final wishCount = context.watch<WishlistViewModel>().ids.length;

    final pages = [
      HomeScreen(onBrowseCollections: () => setState(() => _index = 1)),
      const CollectionsScreen(),
      const WishlistScreen(),
      const CartScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        backgroundColor: Colors.white,
        indicatorColor: LuxuryTheme.warmCream,
        surfaceTintColor: Colors.transparent,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.diamond_outlined),
            selectedIcon: Icon(
              Icons.diamond_rounded,
              color: LuxuryTheme.obsidian,
            ),
            label: 'Maison',
          ),
          const NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(
              Icons.grid_view_rounded,
              color: LuxuryTheme.obsidian,
            ),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: wishCount > 0,
              label: Text('$wishCount'),
              backgroundColor: LuxuryTheme.obsidian,
              child: const Icon(Icons.favorite_border_rounded),
            ),
            selectedIcon: Badge(
              isLabelVisible: wishCount > 0,
              label: Text('$wishCount'),
              backgroundColor: LuxuryTheme.obsidian,
              child: const Icon(
                Icons.favorite_rounded,
                color: LuxuryTheme.crimson,
              ),
            ),
            label: 'Wishlist',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              backgroundColor: LuxuryTheme.champagneGold,
              textColor: LuxuryTheme.obsidian,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              backgroundColor: LuxuryTheme.champagneGold,
              textColor: LuxuryTheme.obsidian,
              child: const Icon(
                Icons.shopping_bag_rounded,
                color: LuxuryTheme.obsidian,
              ),
            ),
            label: 'Bag',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(
              Icons.person_rounded,
              color: LuxuryTheme.obsidian,
            ),
            label: 'Atelier',
          ),
        ],
      ),
    );
  }
}
