// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../theme/gatekeep_theme.dart';
import '../widgets/status_widgets.dart';

/// Security-console login screen powered by Serverpod 4.2 Email Auth IDP.
class LoginScreen extends StatefulWidget {
  final VoidCallback onAuthenticated;
  final Future<void> Function(String newUrl) onServerChanged;

  const LoginScreen({
    super.key,
    required this.onAuthenticated,
    required this.onServerChanged,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final EmailAuthController _authController;
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  String? _errorText;

  static const _demoEmail = 'admin@gatekeep.dev';
  static const _demoPass = 'Gatekeep@2026';

  @override
  void initState() {
    super.initState();
    _authController = EmailAuthController(
      client: client,
      onAuthenticated: () {
        if (mounted) widget.onAuthenticated();
      },
      onError: (err) {
        if (mounted) {
          setState(() {
            _errorText = err.toString().replaceFirst('Exception: ', '');
          });
        }
      },
    )..addListener(() {
        if (mounted) setState(() {});
      });
  }

  @override
  void dispose() {
    _authController.dispose();
    super.dispose();
  }

  Future<void> _submitLogin() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _errorText = null);
    await _authController.login();
  }

  void _fillDemoCredentials() {
    _authController.emailController.text = _demoEmail;
    _authController.passwordController.text = _demoPass;
    setState(() => _errorText = null);
  }

  Future<void> _showServerDialog() async {
    final controller = TextEditingController(text: currentServerUrl);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Server Connection'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Point Gatekeep at your local Serverpod instance or your live Serverpod Cloud URL.',
              style: TextStyle(color: GatekeepColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Serverpod API URL',
                hintText: 'https://your-app.serverpod.space/',
              ),
              style: GatekeepTheme.mono(fontSize: 12.5),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                ActionChip(
                  label: const Text('Local :8080'),
                  onPressed: () => controller.text = 'http://localhost:8080/',
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: GatekeepColors.cyan,
              foregroundColor: const Color(0xFF041016),
            ),
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('Connect'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result != null && result.isNotEmpty) {
      await widget.onServerChanged(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(-0.7, -0.8),
            radius: 1.4,
            colors: [
              Color(0xFF0B2239),
              GatekeepColors.bg,
              Color(0xFF05080D),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: wide ? 1020 : 440),
                child: wide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(flex: 6, child: _buildPitchPanel()),
                          const SizedBox(width: 48),
                          Expanded(flex: 5, child: _buildLoginCard()),
                        ],
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const GatekeepLogoMark(size: 52),
                          const SizedBox(height: 14),
                          const Text(
                            'GATEKEEP',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 2.2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Human-in-the-loop firewall for AI agents. Stop destructive tool calls before they execute.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: GatekeepColors.textSecondary,
                              fontSize: 13.5,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 24),
                          _buildLoginCard(),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPitchPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            GatekeepLogoMark(size: 46),
            SizedBox(width: 14),
            Text(
              'GATEKEEP',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                letterSpacing: 2.4,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'Human-in-the-loop firewall\nfor autonomous AI agents.',
          style: TextStyle(
            fontSize: 38,
            fontWeight: FontWeight.w800,
            height: 1.15,
            letterSpacing: -0.6,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Intercept risky SQL queries, high-value refunds, external emails, and production deploys in real time before they execute.',
          style: TextStyle(
            color: GatekeepColors.textSecondary,
            fontSize: 16,
            height: 1.55,
          ),
        ),
        const SizedBox(height: 28),
        _buildFeatureBullet(
          Icons.bolt_rounded,
          GatekeepColors.cyan,
          'Real-time WebSocket approval cards',
          'Serverpod streams push pending agent actions straight to your phone.',
        ),
        const SizedBox(height: 14),
        _buildFeatureBullet(
          Icons.timer_rounded,
          GatekeepColors.amber,
          'Crash-safe auto-deny timers',
          'Serverpod FutureCalls persist in PostgreSQL and expire even after restarts.',
        ),
        const SizedBox(height: 14),
        _buildFeatureBullet(
          Icons.verified_user_rounded,
          GatekeepColors.emerald,
          'Tamper-evident SHA-256 audit chain',
          'Append-only logs verify cryptographic integrity with a single click.',
        ),
        const SizedBox(height: 28),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: GatekeepColors.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: GatekeepColors.border),
          ),
          child: Text(
            'POST /gate/v1/actions  →  PolicyEngine  →  Human Decision  →  200 / 403 / 408',
            style: GatekeepTheme.mono(
              fontSize: 11.5,
              color: GatekeepColors.cyan,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureBullet(
    IconData icon,
    Color color,
    String title,
    String subtitle,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withValues(alpha: 0.3)),
          ),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  color: GatekeepColors.textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLoginCard() {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: GatekeepColors.surface.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: GatekeepColors.borderStrong),
        boxShadow: const [
          BoxShadow(
            color: Color(0x66000000),
            blurRadius: 36,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Operator Sign In',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            const Text(
              'Protected by Serverpod Auth IDP (JWT)',
              style: TextStyle(
                color: GatekeepColors.textMuted,
                fontSize: 12.5,
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _authController.emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.alternate_email_rounded, size: 18),
                hintText: 'admin@gatekeep.dev',
              ),
              validator: (v) {
                if (v == null || !v.contains('@')) return 'Enter a valid email';
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _authController.passwordController,
              obscureText: _obscurePassword,
              onFieldSubmitted: (_) => _submitLogin(),
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: const Icon(Icons.lock_outline_rounded, size: 18),
                suffixIcon: IconButton(
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 18,
                  ),
                ),
              ),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Enter your password';
                return null;
              },
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: GatekeepColors.crimsonSoft,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: GatekeepColors.crimson.withValues(alpha: 0.45),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.error_outline_rounded,
                      color: GatekeepColors.crimson,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _errorText!,
                        style: const TextStyle(
                          color: Color(0xFFFCA5A5),
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: _authController.isLoading ? null : _submitLogin,
              style: ElevatedButton.styleFrom(
                backgroundColor: GatekeepColors.cyan,
                foregroundColor: const Color(0xFF041016),
                padding: const EdgeInsets.symmetric(vertical: 14),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
              child: _authController.isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Color(0xFF041016),
                      ),
                    )
                  : const Text('Enter Command Center'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _fillDemoCredentials,
              icon: const Icon(Icons.auto_fix_high_rounded, size: 16),
              label: const Text('Fill Demo Judge Credentials'),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: GatekeepColors.surfaceAlt,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: GatekeepColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'HACKATHON JUDGE LOGIN',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.0,
                      fontWeight: FontWeight.w700,
                      color: GatekeepColors.cyan,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Email: $_demoEmail\nPassword: $_demoPass',
                    style: GatekeepTheme.mono(
                      fontSize: 11.5,
                      color: GatekeepColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            InkWell(
              onTap: _showServerDialog,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.dns_rounded,
                      size: 14,
                      color: GatekeepColors.textMuted,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        currentServerUrl,
                        overflow: TextOverflow.ellipsis,
                        style: GatekeepTheme.mono(
                          fontSize: 11,
                          color: GatekeepColors.textMuted,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.edit_rounded,
                      size: 13,
                      color: GatekeepColors.textMuted,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
