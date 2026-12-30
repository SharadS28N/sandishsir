import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../viewmodels/auth_viewmodel.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  static const bool googleSignInEnabled = bool.fromEnvironment(
    'ENABLE_GOOGLE_SIGN_IN',
    defaultValue: false,
  );

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isSignUp = true;
  bool _obscure = true;
  bool _acceptedTerms = false;
  String? _validationError;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit(AuthViewModel auth) async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (_isSignUp && name.isEmpty) {
      setState(() => _validationError = 'Please enter your full name.');
      return;
    }
    if (email.isEmpty) {
      setState(() => _validationError = 'Please enter your email address.');
      return;
    }
    if (password.length < 6) {
      setState(
        () => _validationError = 'Password must contain at least 6 characters.',
      );
      return;
    }
    if (_isSignUp && !_acceptedTerms) {
      setState(() => _validationError = 'Please accept the terms to continue.');
      return;
    }

    setState(() => _validationError = null);
    if (_isSignUp) {
      await auth.signUp(email, password, name);
    } else {
      await auth.signIn(email, password);
    }
  }

  Future<void> _sendPasswordReset(AuthViewModel auth) async {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      setState(() => _validationError = 'Enter your email address first.');
      return;
    }

    setState(() => _validationError = null);
    final sent = await auth.sendPasswordResetEmail(email);
    if (sent && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password reset email sent.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();

    return Scaffold(
      backgroundColor: LuxuryTheme.obsidian,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 900;
          return Row(
            children: [
              if (isWide)
                Expanded(
                  flex: 5,
                  child: Container(
                    margin: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: LuxuryTheme.obsidian,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CustomPaint(painter: _AurelePatternPainter()),
                        Padding(
                          padding: const EdgeInsets.all(48),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: LuxuryTheme.champagneGold,
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'HA',
                                      style: TextStyle(
                                        color: LuxuryTheme.champagneGold,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  const Text(
                                    'HIMALAYA ATELIER',
                                    style: TextStyle(
                                      color: LuxuryTheme.ivory,
                                      letterSpacing: 3,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Text(
                                'The art of\nconsidered living.',
                                style: Theme.of(context).textTheme.displaySmall
                                    ?.copyWith(
                                      color: LuxuryTheme.ivory,
                                      height: 1.08,
                                    ),
                              ),
                              const SizedBox(height: 22),
                              const SizedBox(
                                width: 420,
                                child: Text(
                                  'Create your private account for a tailored collection of exceptional objects.',
                                  style: TextStyle(
                                    color: LuxuryTheme.warmCream,
                                    fontSize: 16,
                                    height: 1.6,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              Expanded(
                flex: isWide ? 4 : 10,
                child: SafeArea(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: isWide ? 64 : 24,
                        vertical: 32,
                      ),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (!isWide) ...[
                              Row(
                                children: [
                                  Container(
                                    width: 38,
                                    height: 38,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: LuxuryTheme.champagneGold,
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'HA',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: LuxuryTheme.champagneGold,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Text(
                                    'HIMALAYA ATELIER',
                                    style: TextStyle(
                                      letterSpacing: 2.2,
                                      color: LuxuryTheme.ivory,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 42),
                            ],
                            Text(
                              _isSignUp ? 'Create account' : 'Welcome back',
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(fontSize: 36),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _isSignUp
                                  ? 'Join Himalaya Atelier and discover handcrafted Nepali goods.'
                                  : 'Sign in to continue to your collection.',
                              style: const TextStyle(
                                color: LuxuryTheme.taupe,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 32),
                            if (_isSignUp) ...[
                              TextField(
                                controller: _nameController,
                                textCapitalization: TextCapitalization.words,
                                decoration: const InputDecoration(
                                  labelText: 'Full name',
                                  prefixIcon: Icon(Icons.person_outline),
                                ),
                              ),
                              const SizedBox(height: 14),
                            ],
                            TextField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              autofillHints: const [AutofillHints.email],
                              decoration: const InputDecoration(
                                labelText: 'Email address',
                                prefixIcon: Icon(Icons.mail_outline),
                              ),
                            ),
                            const SizedBox(height: 14),
                            TextField(
                              controller: _passwordController,
                              obscureText: _obscure,
                              autofillHints: const [AutofillHints.password],
                              onSubmitted: (_) => _submit(auth),
                              decoration: InputDecoration(
                                labelText: 'Password',
                                prefixIcon: const Icon(Icons.lock_outline),
                                suffixIcon: IconButton(
                                  tooltip: _obscure
                                      ? 'Show password'
                                      : 'Hide password',
                                  onPressed: () =>
                                      setState(() => _obscure = !_obscure),
                                  icon: Icon(
                                    _obscure
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                  ),
                                ),
                              ),
                            ),
                            if (!_isSignUp)
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: auth.isBusy
                                      ? null
                                      : () => _sendPasswordReset(auth),
                                  child: const Text('Forgot password?'),
                                ),
                              ),
                            if (_isSignUp) ...[
                              const SizedBox(height: 18),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: Checkbox(
                                      value: _acceptedTerms,
                                      onChanged: (value) => setState(
                                        () => _acceptedTerms = value ?? false,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.only(top: 2),
                                      child: Text(
                                        'I agree to the Terms of Service and Privacy Policy.',
                                        style: TextStyle(
                                          color: LuxuryTheme.taupe,
                                          height: 1.45,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                            if (_validationError != null ||
                                auth.error != null) ...[
                              const SizedBox(height: 14),
                              Text(
                                _validationError ?? auth.error!,
                                style: const TextStyle(
                                  color: LuxuryTheme.crimson,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: auth.isBusy
                                  ? null
                                  : () => _submit(auth),
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size.fromHeight(54),
                              ),
                              child: auth.isBusy
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: LuxuryTheme.ivory,
                                      ),
                                    )
                                  : Text(
                                      _isSignUp ? 'CREATE ACCOUNT' : 'SIGN IN',
                                    ),
                            ),
                            const SizedBox(height: 20),
                            if (AuthScreen.googleSignInEnabled) ...[
                              Row(
                                children: [
                                  const Expanded(
                                    child: Divider(color: LuxuryTheme.border),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                    ),
                                    child: Text(
                                      'OR CONTINUE WITH',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: LuxuryTheme.taupe,
                                            letterSpacing: 1.1,
                                          ),
                                    ),
                                  ),
                                  const Expanded(
                                    child: Divider(color: LuxuryTheme.border),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              OutlinedButton.icon(
                                onPressed: auth.isBusy
                                    ? null
                                    : () => auth.signInWithGoogle(),
                                icon: const Icon(
                                  Icons.g_mobiledata_rounded,
                                  size: 28,
                                ),
                                label: const Text('Continue with Google'),
                                style: OutlinedButton.styleFrom(
                                  minimumSize: const Size.fromHeight(52),
                                  side: const BorderSide(
                                    color: LuxuryTheme.border,
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  _isSignUp
                                      ? 'Already have an account?'
                                      : 'New to Himalaya Atelier?',
                                  style: const TextStyle(
                                    color: LuxuryTheme.taupe,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    auth.clearError();
                                    setState(() {
                                      _isSignUp = !_isSignUp;
                                      _validationError = null;
                                    });
                                  },
                                  child: Text(
                                    _isSignUp ? 'Sign in' : 'Create account',
                                    style: const TextStyle(
                                      color: LuxuryTheme.champagneGold,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AurelePatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = LuxuryTheme.champagneGold.withValues(alpha: 0.07)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (var i = -4; i < 12; i++) {
      final dx = i * 78.0;
      canvas.drawLine(
        Offset(dx, 0),
        Offset(dx + size.height * 0.55, size.height),
        paint,
      );
      canvas.drawLine(
        Offset(dx + size.width, 0),
        Offset(dx + size.width - size.height * 0.55, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
