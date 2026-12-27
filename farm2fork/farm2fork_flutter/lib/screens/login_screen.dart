import 'package:farm2fork_client/farm2fork_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../client.dart';
import '../theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.onLogin});

  final void Function(String token, UserDto user) onLogin;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController(text: 'admin@farm2fork.demo');
  final _passwordController = TextEditingController(text: r'Farm2Fork@123');
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final response = await client.auth.login(
        _emailController.text.trim(),
        _passwordController.text,
      );
      widget.onLogin(response.token, response.user);
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(
        () => _error = 'Login failed. Check credentials or server connection.',
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0.5, -1.2),
            radius: 1.1,
            colors: [F2fColors.bgGlow, F2fColors.bg],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Container(
              width: 420,
              padding: const EdgeInsets.all(36),
              decoration: BoxDecoration(
                color: F2fColors.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFF2A4B3C)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x66000000),
                    blurRadius: 60,
                    offset: Offset(0, 20),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFB8F1CB),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.eco_rounded,
                      color: Color(0xFF0C3022),
                      size: 26,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('SUPPLY CHAIN INTELLIGENCE', style: monoStyle(10)),
                  const SizedBox(height: 8),
                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.manrope(
                        fontSize: 36,
                        fontWeight: FontWeight.w800,
                        color: F2fColors.text,
                        letterSpacing: -1.0,
                      ),
                      children: const [
                        TextSpan(text: 'Farm'),
                        TextSpan(
                          text: '2',
                          style: TextStyle(color: Color(0xFF9CE5B5)),
                        ),
                        TextSpan(text: 'Fork'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Secure environmental traceability, from harvest to handoff.',
                    style: TextStyle(color: F2fColors.muted, fontSize: 13),
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    'Email',
                    style: TextStyle(color: Color(0xFF9DB5A7), fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    onSubmitted: (_) => _submit(),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Password',
                    style: TextStyle(color: Color(0xFF9DB5A7), fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    onSubmitted: (_) => _submit(),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _error!,
                      style: const TextStyle(
                        color: F2fColors.danger,
                        fontSize: 12,
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: _loading ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: F2fColors.mintBright,
                        foregroundColor: F2fColors.mintDarkText,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: _loading
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: F2fColors.mintDarkText,
                              ),
                            )
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Enter dashboard',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                                SizedBox(width: 6),
                                Icon(Icons.north_east_rounded, size: 17),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    r'Demo: admin@farm2fork.demo / Farm2Fork@123',
                    style: monoStyle(10, color: const Color(0xFF789588), letterSpacing: 0.2),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
