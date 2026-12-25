// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gatekeep_client/gatekeep_client.dart';

import '../client.dart';
import '../theme/gatekeep_theme.dart';
import '../widgets/status_widgets.dart';

/// One-click interactive Simulator so hackathon judges can trigger real AI
/// agent actions without opening a terminal.
class SimulatorScreen extends StatefulWidget {
  final VoidCallback onJumpToQueue;

  const SimulatorScreen({super.key, required this.onJumpToQueue});

  @override
  State<SimulatorScreen> createState() => _SimulatorScreenState();
}

class _SimulatorScreenState extends State<SimulatorScreen> {
  String? _busyPreset;
  SimulationResult? _lastResult;
  String? _error;

  final _customAgentCtrl = TextEditingController(text: 'demo-agent');
  final _customToolCtrl = TextEditingController(text: 'sql.execute');
  final _customPayloadCtrl = TextEditingController(
    text: '{\n  "query": "DELETE FROM invoices WHERE id = 42",\n  "database": "production"\n}',
  );

  @override
  void dispose() {
    _customAgentCtrl.dispose();
    _customToolCtrl.dispose();
    _customPayloadCtrl.dispose();
    super.dispose();
  }

  Future<void> _trigger(String preset) async {
    setState(() {
      _busyPreset = preset;
      _error = null;
    });
    try {
      final res = await client.approval.simulateAction(
        preset: preset,
        customAgent: preset == 'custom' ? _customAgentCtrl.text : null,
        customTool: preset == 'custom' ? _customToolCtrl.text : null,
        customPayloadJson: preset == 'custom' ? _customPayloadCtrl.text : null,
      );
      if (mounted) {
        setState(() => _lastResult = res);
      }
    } catch (e) {
      if (mounted) setState(() => _error = '$e');
    } finally {
      if (mounted) setState(() => _busyPreset = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final gatewayUrl = deriveGatewayBaseUrl();
    final curlSample =
        'curl -X POST $gatewayUrl/gate/v1/actions \\\n'
        '  -H "Content-Type: application/json" \\\n'
        '  -H "X-Agent-Key: gk_demo_rogue_agent_2026" \\\n'
        '  -d \'{"agent":"billing-bot","tool":"stripe.refund","payload":{"amount":25000}}\'';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      children: [
        const Text(
          'AI Agent Action Simulator',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 2),
        const Text(
          'Fire real agent tool calls through the exact same PolicyEngine, AuditService, FutureCall, and WebSocket stream pipeline.',
          style: TextStyle(color: GatekeepColors.textSecondary, fontSize: 13),
        ),
        const SizedBox(height: 16),
        if (_lastResult != null) _buildLastResultBanner(_lastResult!),
        if (_error != null) ...[
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: GatekeepColors.crimsonSoft,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: GatekeepColors.crimson.withValues(alpha: 0.5),
              ),
            ),
            child: Text(
              _error!,
              style: const TextStyle(color: Color(0xFFFCA5A5), fontSize: 13),
            ),
          ),
        ],
        LayoutBuilder(
          builder: (context, constraints) {
            final crossCount = constraints.maxWidth >= 900
                ? 3
                : constraints.maxWidth >= 560
                    ? 2
                    : 1;
            final spacing = 12.0;
            final cardWidth =
                (constraints.maxWidth - spacing * (crossCount - 1)) / crossCount;

            final presets = [
              (
                'safe_read',
                'Safe Read Query',
                'sql.execute • SELECT orders LIMIT 25',
                'Expected: 200 Auto-Allow',
                Icons.check_circle_outline_rounded,
                GatekeepColors.cyan,
              ),
              (
                'risky_refund',
                'Risky Refund ₹25,000',
                'stripe.refund • amount: 25000 INR',
                'Expected: Hold for Approval',
                Icons.payments_rounded,
                GatekeepColors.amber,
              ),
              (
                'drop_orders',
                'Drop Orders Table',
                'sql.execute • DROP TABLE orders;',
                'Expected: 403 Auto-Block',
                Icons.gpp_bad_rounded,
                GatekeepColors.crimson,
              ),
              (
                'delete_users',
                'Delete Inactive Users',
                'sql.execute • DELETE FROM users ...',
                'Expected: Hold for Approval',
                Icons.delete_sweep_rounded,
                GatekeepColors.amber,
              ),
              (
                'external_email',
                'External Data Email',
                'gmail.send_email • @external-corp.io',
                'Expected: Hold for Approval',
                Icons.mark_email_unread_rounded,
                GatekeepColors.amber,
              ),
              (
                'prod_deploy',
                'Production Deploy',
                'deploy.service • payments-api → prod',
                'Expected: Hold for Approval',
                Icons.rocket_launch_rounded,
                GatekeepColors.violet,
              ),
            ];

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final (id, title, subtitle, outcome, icon, color) in presets)
                  SizedBox(
                    width: cardWidth,
                    child: _PresetCard(
                      title: title,
                      subtitle: subtitle,
                      outcome: outcome,
                      icon: icon,
                      color: color,
                      busy: _busyPreset == id,
                      onTap: () => _trigger(id),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: GatekeepColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: GatekeepColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.tune_rounded, color: GatekeepColors.cyan, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Custom Action Builder',
                    style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _customAgentCtrl,
                      decoration: const InputDecoration(labelText: 'Agent Name'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _customToolCtrl,
                      decoration: const InputDecoration(labelText: 'Tool Name'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _customPayloadCtrl,
                maxLines: 5,
                style: GatekeepTheme.mono(fontSize: 12),
                decoration: const InputDecoration(
                  labelText: 'Payload JSON',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 14),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: GatekeepColors.cyan,
                  foregroundColor: const Color(0xFF041016),
                ),
                onPressed:
                    _busyPreset == 'custom' ? null : () => _trigger('custom'),
                icon: _busyPreset == 'custom'
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Color(0xFF041016),
                        ),
                      )
                    : const Icon(Icons.send_rounded, size: 17),
                label: const Text(
                  'Send Custom Agent Action',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: GatekeepColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: GatekeepColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.terminal_rounded,
                    color: GatekeepColors.emerald,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Test via HTTP Gateway (curl)',
                      style:
                          TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Copy curl command',
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: curlSample));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Copied curl command')),
                      );
                    },
                    icon: const Icon(Icons.copy_rounded, size: 17),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              HighlightedPayload(payload: curlSample, maxLines: 8),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLastResultBanner(SimulationResult result) {
    final color = switch (result.status) {
      ActionStatus.autoAllowed => GatekeepColors.cyan,
      ActionStatus.autoBlocked => GatekeepColors.crimson,
      ActionStatus.pending => GatekeepColors.amber,
      _ => GatekeepColors.emerald,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 12,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  StatusPill(status: result.status, compact: true),
                  const SizedBox(width: 8),
                  Text(
                    'Request #${result.requestId}  •  Risk ${result.riskScore}/100',
                    style: GatekeepTheme.mono(
                      fontSize: 11.5,
                      color: GatekeepColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                result.message,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14.5,
                  color: color,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                result.humanSummary,
                style: const TextStyle(
                  color: GatekeepColors.textSecondary,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
          if (result.status == ActionStatus.pending)
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: GatekeepColors.amber,
                foregroundColor: const Color(0xFF1A1002),
              ),
              onPressed: widget.onJumpToQueue,
              icon: const Icon(Icons.arrow_forward_rounded, size: 17),
              label: const Text(
                'Review in Queue',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
        ],
      ),
    );
  }
}

class _PresetCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String outcome;
  final IconData icon;
  final Color color;
  final bool busy;
  final VoidCallback onTap;

  const _PresetCard({
    required this.title,
    required this.subtitle,
    required this.outcome,
    required this.icon,
    required this.color,
    required this.busy,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: GatekeepColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: busy ? null : onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color.withValues(alpha: 0.38)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: busy
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: color,
                            ),
                          )
                        : Icon(icon, size: 18, color: color),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.play_arrow_rounded,
                    color: color.withValues(alpha: 0.8),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GatekeepTheme.mono(
                  fontSize: 11,
                  color: GatekeepColors.textSecondary,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  outcome,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
