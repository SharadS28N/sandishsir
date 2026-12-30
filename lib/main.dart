import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/nepali_theme.dart';
import 'data/repositories/address_repository.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/cart_repository.dart';
import 'data/repositories/catalog_repository.dart';
import 'data/repositories/order_repository.dart';
import 'data/repositories/wishlist_repository.dart';
import 'data/services/firebase_bootstrap_service.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'viewmodels/cart_viewmodel.dart';
import 'viewmodels/catalog_viewmodel.dart';
import 'viewmodels/order_viewmodel.dart';
import 'viewmodels/testing_console_viewmodel.dart';
import 'viewmodels/wishlist_viewmodel.dart';
import 'views/auth/auth_screen.dart';
import 'views/shell/main_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await FirebaseBootstrapService.ensureInitialized();

  runApp(const MaisonAureleApp());
}

class MaisonAureleApp extends StatelessWidget {
  const MaisonAureleApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize repositories
    final authRepo = FirebaseAuthRepository();
    final catalogRepo = FirestoreCatalogRepository();
    final cartRepo = FirestoreCartRepository();
    final wishlistRepo = FirestoreWishlistRepository();
    final orderRepo = FirestoreOrderRepository();
    final addressRepo = FirestoreAddressRepository();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(authRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => CatalogViewModel(catalogRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => TestingConsoleViewModel(catalogRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => CartViewModel(cartRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => WishlistViewModel(wishlistRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => OrderViewModel(orderRepo, addressRepo),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Himalaya Shop',
        theme: NepaliTheme.lightTheme,
        home: const _RootGate(),
      ),
    );
  }
}

class _RootGate extends StatelessWidget {
  const _RootGate();

  @override
  Widget build(BuildContext context) {
    if (!FirebaseBootstrapService.isInitialized) {
      return _FirebaseSetupErrorScreen(
        message: FirebaseBootstrapService.initError ??
            'Check your Firebase app configuration and try again.',
      );
    }

    final auth = context.watch<AuthViewModel>();

    if (auth.isInitializing) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            color: NepaliTheme.bhrikutiRed,
          ),
        ),
      );
    }

    return auth.isSignedIn
        ? const MainShell()
        : const AuthScreen();
  }
}

class _FirebaseSetupErrorScreen extends StatelessWidget {
  const _FirebaseSetupErrorScreen({
    required this.message,
  });

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NepaliTheme.peaceWhite,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 480,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.cloud_off_outlined,
                  size: 44,
                  color: NepaliTheme.bhrikutiRed,
                ),
                const SizedBox(height: 18),
                Text(
                  'Firebase setup required',
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  message,
                  style: const TextStyle(
                    color: NepaliTheme.monasteryGray,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
