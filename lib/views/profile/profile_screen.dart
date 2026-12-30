import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../../viewmodels/order_viewmodel.dart';
import '../widgets/firebase_connection_test_panel.dart';
import '../widgets/cloudinary_test_panel.dart';
import '../orders/orders_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();
    final orderCount = context.watch<OrderViewModel>().orders.length;
    final user = auth.user;
    final photoUrl = user?.photoUrl;
    final initials = (user?.displayName ?? 'Client')
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part[0].toUpperCase())
        .join();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        AppBar(title: const Text('ACCOUNT')),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [LuxuryTheme.cardElevated, LuxuryTheme.cardDark],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: LuxuryTheme.border),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: LuxuryTheme.champagneGold,
                backgroundImage: photoUrl?.isNotEmpty == true
                    ? NetworkImage(photoUrl!)
                    : null,
                child: photoUrl?.isNotEmpty == true
                    ? null
                    : Text(
                        initials.isEmpty ? 'C' : initials,
                        style: const TextStyle(
                          color: LuxuryTheme.obsidian,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user?.displayName ?? 'Client',
                      style: const TextStyle(
                        color: LuxuryTheme.ivory,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      user?.email ?? '',
                      style: const TextStyle(
                        color: LuxuryTheme.warmCream,
                        fontSize: 12.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user?.tier ?? 'Private Client',
                      style: const TextStyle(
                        color: LuxuryTheme.champagneGold,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.inventory_2_outlined),
            title: const Text('Orders & tracking'),
            subtitle: Text('$orderCount order(s)'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const OrdersScreen()),
              );
            },
          ),
        ),
        if (kDebugMode) ...[
          const SizedBox(height: 16),
          const FirebaseConnectionTestPanel(),
          const SizedBox(height: 12),
          const CloudinaryTestPanel(),
        ],
        const SizedBox(height: 20),
        OutlinedButton.icon(
          onPressed: auth.signOut,
          icon: const Icon(Icons.logout_rounded, color: LuxuryTheme.crimson),
          label: const Text(
            'SIGN OUT',
            style: TextStyle(color: LuxuryTheme.crimson),
          ),
        ),
      ],
    );
  }
}
