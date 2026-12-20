import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../viewmodels/testing_console_viewmodel.dart';

class FirebaseConnectionTestPanel extends StatelessWidget {
  const FirebaseConnectionTestPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final diagnostics = context.watch<TestingConsoleViewModel>();
    final statusColor = diagnostics.firestoreReachable == true
        ? LuxuryTheme.emerald
        : LuxuryTheme.taupe;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'FIREBASE TEST CONNECTION',
              style: Theme.of(context).textTheme.labelLarge
                  ?.copyWith(color: LuxuryTheme.deepGold, letterSpacing: 1.2),
            ),
            const SizedBox(height: 8),
            Text(
              'Firebase initialization: '
              '${diagnostics.firebaseInitialized ? 'ready' : 'failed'}',
              style: TextStyle(
                color: diagnostics.firebaseInitialized
                    ? LuxuryTheme.emerald
                    : LuxuryTheme.crimson,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              diagnostics.statusMessage,
              style: TextStyle(color: statusColor, height: 1.4),
            ),
            if (diagnostics.firebaseError != null) ...[
              const SizedBox(height: 8),
              SelectableText(
                diagnostics.firebaseError!,
                style: const TextStyle(
                  color: LuxuryTheme.crimson,
                  fontSize: 12,
                ),
              ),
            ],
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: diagnostics.isBusy ? null : diagnostics.runDiagnostics,
              icon: diagnostics.isBusy
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.cloud_done_outlined),
              label: Text(
                diagnostics.isBusy ? 'CHECKING…' : 'CHECK FIRESTORE CONNECTION',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
