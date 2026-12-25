// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gatekeep_client/gatekeep_client.dart';

import '../client.dart';
import '../theme/gatekeep_theme.dart';
import '../widgets/status_widgets.dart';

/// Manages deterministic firewall Policies and SHA-256 hashed Agent API Keys.
class PoliciesKeysScreen extends StatefulWidget {
  const PoliciesKeysScreen({super.key});

  @override
  State<PoliciesKeysScreen> createState() => _PoliciesKeysScreenState();
}

class _PoliciesKeysScreenState extends State<PoliciesKeysScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;
  List<Policy> _policies = [];
  List<AgentKey> _keys = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
    _loadAll();
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    try {
      final results = await Future.wait([
        client.approval.listPolicies(),
        client.approval.listAgentKeys(),
      ]);
      if (!mounted) return;
      setState(() {
        _policies = results[0] as List<Policy>;
        _keys = results[1] as List<AgentKey>;
        _error = null;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  Future<void> _togglePolicy(Policy policy, bool enabled) async {
    try {
      await client.approval.savePolicy(policy.copyWith(isEnabled: enabled));
      await _loadAll();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Failed to update: $e')));
      }
    }
  }

  Future<void> _openPolicyEditor([Policy? existing]) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final patternCtrl =
        TextEditingController(text: existing?.toolPattern ?? 'sql.*');
    final kwCtrl = TextEditingController(text: existing?.matchKeywords ?? '');
    final amountCtrl = TextEditingController(
      text: existing?.amountThreshold?.toString() ?? '',
    );
    final riskCtrl =
        TextEditingController(text: '${existing?.riskLevel ?? 70}');
    final timeoutCtrl =
        TextEditingController(text: '${existing?.timeoutSeconds ?? 45}');
    final priorityCtrl =
        TextEditingController(text: '${existing?.priority ?? 60}');
    var decision = existing?.decision ?? PolicyDecision.requireApproval;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: Text(existing == null ? 'Create Policy Rule' : 'Edit Policy Rule'),
          content: SizedBox(
            width: 480,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Rule Name'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: descCtrl,
                    decoration: const InputDecoration(labelText: 'Description'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: patternCtrl,
                    style: GatekeepTheme.mono(fontSize: 12.5),
                    decoration: const InputDecoration(
                      labelText: 'Tool Pattern (wildcards allowed)',
                      hintText: 'sql.*, stripe.refund, *.send_email',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: kwCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Match Keywords (comma-separated)',
                      hintText: 'DROP, DELETE, TRUNCATE',
                    ),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<PolicyDecision>(
                    initialValue: decision,
                    decoration: const InputDecoration(labelText: 'Decision'),
                    items: const [
                      DropdownMenuItem(
                        value: PolicyDecision.autoAllow,
                        child: Text('Auto-Allow (200)'),
                      ),
                      DropdownMenuItem(
                        value: PolicyDecision.requireApproval,
                        child: Text('Require Human Approval'),
                      ),
                      DropdownMenuItem(
                        value: PolicyDecision.autoBlock,
                        child: Text('Auto-Block (403)'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setModalState(() => decision = v);
                    },
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: amountCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Amount > (INR, optional)',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: riskCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Base Risk (1-100)',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: timeoutCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Timeout (sec)',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: priorityCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Priority (low = first)',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: GatekeepColors.cyan,
                foregroundColor: const Color(0xFF041016),
              ),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Save Policy'),
            ),
          ],
        ),
      ),
    );

    if (saved == true) {
      final now = DateTime.now().toUtc();
      final policy = Policy(
        id: existing?.id,
        name: nameCtrl.text.trim(),
        description: descCtrl.text.trim(),
        toolPattern: patternCtrl.text.trim(),
        matchKeywords: kwCtrl.text.trim(),
        amountThreshold: double.tryParse(amountCtrl.text.trim()),
        decision: decision,
        riskLevel: int.tryParse(riskCtrl.text.trim()) ?? 70,
        timeoutSeconds: int.tryParse(timeoutCtrl.text.trim()) ?? 45,
        priority: int.tryParse(priorityCtrl.text.trim()) ?? 60,
        isEnabled: existing?.isEnabled ?? true,
        createdAt: existing?.createdAt ?? now,
        updatedAt: now,
      );
      try {
        await client.approval.savePolicy(policy);
        await _loadAll();
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('Save failed: $e')));
        }
      }
    }

    nameCtrl.dispose();
    descCtrl.dispose();
    patternCtrl.dispose();
    kwCtrl.dispose();
    amountCtrl.dispose();
    riskCtrl.dispose();
    timeoutCtrl.dispose();
    priorityCtrl.dispose();
  }

  Future<void> _deletePolicy(Policy policy) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Policy?'),
        content: Text('Remove "${policy.name}" from the policy engine?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: GatekeepColors.crimson,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirm != true || policy.id == null) return;
    await client.approval.deletePolicy(policy.id!);
    await _loadAll();
  }

  Future<void> _createAgentKey() async {
    final nameCtrl = TextEditingController();
    final agentName = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Create Agent API Key'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'The raw key will be displayed ONCE. Gatekeep stores only its SHA-256 hash in PostgreSQL.',
              style: TextStyle(color: GatekeepColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: nameCtrl,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Agent Name',
                hintText: 'e.g. billing-bot, support-copilot',
              ),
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
            onPressed: () => Navigator.pop(ctx, nameCtrl.text.trim()),
            child: const Text('Generate Key'),
          ),
        ],
      ),
    );
    nameCtrl.dispose();
    if (agentName == null || agentName.isEmpty) return;

    try {
      final created = await client.approval.createAgentKey(agentName);
      await _loadAll();
      if (!mounted) return;
      await showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.key_rounded, color: GatekeepColors.emerald),
              SizedBox(width: 8),
              Text('Copy Your New API Key'),
            ],
          ),
          content: SizedBox(
            width: 460,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Agent: ${created.agentName}\nThis raw key will NOT be shown again.',
                  style: const TextStyle(
                    color: GatekeepColors.amber,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF05080E),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: GatekeepColors.emerald.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: SelectableText(
                          created.rawKey,
                          style: GatekeepTheme.mono(
                            fontSize: 12.5,
                            color: GatekeepColors.emerald,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: created.rawKey));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('API key copied!')),
                          );
                        },
                        icon: const Icon(Icons.copy_rounded, size: 18),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Done'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Failed to create key: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Policies & Agent Keys',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 2),
              const Text(
                'Configure deterministic firewall rules and SHA-256 hashed agent credentials.',
                style: TextStyle(
                  color: GatekeepColors.textSecondary,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 12),
              TabBar(
                controller: _tabs,
                indicatorColor: GatekeepColors.cyan,
                labelColor: GatekeepColors.cyan,
                unselectedLabelColor: GatekeepColors.textSecondary,
                tabs: [
                  Tab(text: 'Policies (${_policies.length})'),
                  Tab(text: 'Agent Keys (${_keys.length})'),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : _error != null
                  ? EmptyStateView(
                      icon: Icons.error_outline_rounded,
                      title: 'Could not load settings',
                      subtitle: _error!,
                      action: ElevatedButton(
                        onPressed: _loadAll,
                        child: const Text('Retry'),
                      ),
                    )
                  : TabBarView(
                      controller: _tabs,
                      children: [
                        _buildPoliciesTab(),
                        _buildKeysTab(),
                      ],
                    ),
        ),
      ],
    );
  }

  Widget _buildPoliciesTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: GatekeepColors.cyan,
              foregroundColor: const Color(0xFF041016),
            ),
            onPressed: () => _openPolicyEditor(),
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text(
              'New Policy Rule',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ),
        const SizedBox(height: 14),
        for (final policy in _policies) ...[
          _buildPolicyCard(policy),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildPolicyCard(Policy p) {
    final (label, color) = switch (p.decision) {
      PolicyDecision.autoAllow => ('AUTO-ALLOW', GatekeepColors.cyan),
      PolicyDecision.requireApproval => ('REQUIRE APPROVAL', GatekeepColors.amber),
      PolicyDecision.autoBlock => ('AUTO-BLOCK', GatekeepColors.crimson),
    };

    return Opacity(
      opacity: p.isEnabled ? 1 : 0.55,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: GatekeepColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: p.isEnabled
                ? color.withValues(alpha: 0.35)
                : GatekeepColors.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        p.name,
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: color,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: p.isEnabled,
                  activeThumbColor: GatekeepColors.emerald,
                  onChanged: (v) => _togglePolicy(p, v),
                ),
              ],
            ),
            if (p.description.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                p.description,
                style: const TextStyle(
                  color: GatekeepColors.textSecondary,
                  fontSize: 12.5,
                ),
              ),
            ],
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _tag('tool: ${p.toolPattern}', GatekeepColors.cyan),
                if (p.matchKeywords.isNotEmpty)
                  _tag('kw: ${p.matchKeywords}', GatekeepColors.amber),
                if (p.amountThreshold != null)
                  _tag('> ₹${p.amountThreshold!.toStringAsFixed(0)}', GatekeepColors.violet),
                _tag('risk ${p.riskLevel}', GatekeepColors.riskColor(p.riskLevel)),
                _tag('timeout ${p.timeoutSeconds}s', GatekeepColors.textSecondary),
                _tag('priority ${p.priority}', GatekeepColors.textMuted),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () => _openPolicyEditor(p),
                  icon: const Icon(Icons.edit_rounded, size: 15),
                  label: const Text('Edit'),
                ),
                TextButton.icon(
                  onPressed: () => _deletePolicy(p),
                  style: TextButton.styleFrom(
                    foregroundColor: GatekeepColors.crimson,
                  ),
                  icon: const Icon(Icons.delete_outline_rounded, size: 15),
                  label: const Text('Delete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _tag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: GatekeepColors.surfaceAlt,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: GatekeepColors.border),
      ),
      child: Text(
        text,
        style: GatekeepTheme.mono(fontSize: 10.5, color: color),
      ),
    );
  }

  Widget _buildKeysTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          runSpacing: 10,
          children: [
            const Text(
              'Only SHA-256 key hashes are stored in PostgreSQL.',
              style: TextStyle(
                color: GatekeepColors.textSecondary,
                fontSize: 12.5,
              ),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: GatekeepColors.cyan,
                foregroundColor: const Color(0xFF041016),
              ),
              onPressed: _createAgentKey,
              icon: const Icon(Icons.vpn_key_rounded, size: 17),
              label: const Text(
                'Create Agent Key',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        for (final key in _keys) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: GatekeepColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: key.isActive
                    ? GatekeepColors.border
                    : GatekeepColors.crimson.withValues(alpha: 0.4),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: key.isActive
                        ? GatekeepColors.emeraldSoft
                        : GatekeepColors.crimsonSoft,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.key_rounded,
                    size: 18,
                    color: key.isActive
                        ? GatekeepColors.emerald
                        : GatekeepColors.crimson,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        key.agentName,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${key.keyPrefix}  •  Created ${formatDateTime(key.createdAt)}'
                        '${key.lastUsedAt != null ? '  •  Used ${formatShortTime(key.lastUsedAt!)}' : ''}',
                        style: GatekeepTheme.mono(
                          fontSize: 11,
                          color: GatekeepColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: key.isActive,
                  activeThumbColor: GatekeepColors.emerald,
                  onChanged: (v) async {
                    if (key.id == null) return;
                    await client.approval.setAgentKeyActive(key.id!, v);
                    await _loadAll();
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
