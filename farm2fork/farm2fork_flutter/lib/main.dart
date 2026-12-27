import 'package:farm2fork_client/farm2fork_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'client.dart';
import 'screens/dashboard_screen.dart';
import 'screens/login_screen.dart';
import 'theme.dart';

const _tokenKey = 'f2f_token';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const Farm2ForkApp());
}

class Farm2ForkApp extends StatelessWidget {
  const Farm2ForkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Farm2Fork Traceability',
      debugShowCheckedModeBanner: false,
      theme: buildF2fTheme(),
      home: const _AuthGate(),
    );
  }
}

class _AuthGate extends StatefulWidget {
  const _AuthGate();

  @override
  State<_AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<_AuthGate> {
  String? _token;
  UserDto? _user;
  bool _checking = true;

  @override
  void initState() {
    super.initState();
    _restoreSession();
  }

  Future<void> _restoreSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_tokenKey);
      if (saved != null && saved.isNotEmpty) {
        final user = await client.auth.me(saved);
        if (mounted) {
          setState(() {
            _token = saved;
            _user = user;
          });
        }
      }
    } catch (_) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_tokenKey);
    } finally {
      if (mounted) setState(() => _checking = false);
    }
  }

  Future<void> _onLogin(String token, UserDto user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    if (mounted) {
      setState(() {
        _token = token;
        _user = user;
      });
    }
  }

  Future<void> _onLogout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    if (mounted) {
      setState(() {
        _token = null;
        _user = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_checking) {
      return const Scaffold(
        backgroundColor: F2fColors.bg,
        body: Center(
          child: CircularProgressIndicator(color: F2fColors.mint),
        ),
      );
    }
    if (_token != null && _user != null) {
      return DashboardScreen(
        token: _token!,
        user: _user!,
        onLogout: _onLogout,
      );
    }
    return LoginScreen(onLogin: _onLogin);
  }
}
