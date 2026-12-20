import 'package:flutter/material.dart';

import '../theme/luxury_theme.dart';

/// Persistent non-production indicator reminding testers that payments,
/// orders, and Firebase writes are operating in Testing Phase mode.
class TestingPhaseBanner extends StatelessWidget {
  const TestingPhaseBanner({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 14,
        vertical: compact ? 5 : 7,
      ),
      decoration: const BoxDecoration(
        color: LuxuryTheme.espresso,
        border: Border(
          bottom: BorderSide(color: LuxuryTheme.champagneGold, width: 0.8),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.science_outlined,
            size: 14,
            color: LuxuryTheme.champagneGold,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              compact
                  ? 'TESTING PHASE • SANDBOX MODE (NON-PRODUCTION)'
                  : 'TESTING PHASE ONLY • FIREBASE SANDBOX • NO REAL CHARGES',
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: LuxuryTheme.ivory,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
