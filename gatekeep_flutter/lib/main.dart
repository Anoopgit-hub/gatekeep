// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client.dart';
import 'screens/home_shell.dart';
import 'screens/login_screen.dart';
import 'theme/gatekeep_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const GatekeepApp());
}

class GatekeepApp extends StatefulWidget {
  const GatekeepApp({super.key});

  @override
  State<GatekeepApp> createState() => _GatekeepAppState();
}

class _GatekeepAppState extends State<GatekeepApp> {
  void _onAuthChanged() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_onAuthChanged);
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_onAuthChanged);
    super.dispose();
  }

  Future<void> _handleServerChanged(String newUrl) async {
    client.auth.authInfoListenable.removeListener(_onAuthChanged);
    await switchServerUrl(newUrl);
    client.auth.authInfoListenable.addListener(_onAuthChanged);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final authenticated = client.auth.isAuthenticated;

    return MaterialApp(
      title: 'Gatekeep — AI Agent Action Firewall',
      debugShowCheckedModeBanner: false,
      theme: GatekeepTheme.buildDarkTheme(),
      themeMode: ThemeMode.dark,
      home: authenticated
          ? HomeShell(
              key: ValueKey('home-$currentServerUrl'),
              onSignOut: () async {
                await client.auth.signOutDevice();
              },
              onServerChanged: _handleServerChanged,
            )
          : LoginScreen(
              key: ValueKey('login-$currentServerUrl'),
              onAuthenticated: () {
                if (mounted) setState(() {});
              },
              onServerChanged: _handleServerChanged,
            ),
    );
  }
}
