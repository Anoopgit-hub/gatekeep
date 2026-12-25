// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:gatekeep_client/gatekeep_client.dart';

import '../client.dart';
import '../theme/gatekeep_theme.dart';
import '../widgets/status_widgets.dart';

/// Combined Action History (filterable by status & agent) and append-only,
/// hash-chained Audit Log with one-click SHA-256 chain integrity verification.
class AuditScreen extends StatefulWidget {
  final int refreshTick;

  const AuditScreen({super.key, required this.refreshTick});

  @override
  State<AuditScreen> createState() => _AuditScreenState();
}

class _AuditScreenState extends State<AuditScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;
  List<ActionRequest> _requests = [];
  List<AuditEntry> _auditEntries = [];
  ActionStatus? _statusFilter;
  String _agentFilter = '';
  bool _loading = true;
  bool _verifying = false;
  AuditVerificationResult? _verification;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
    _loadData();
  }

  @override
  void didUpdateWidget(covariant AuditScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshTick != widget.refreshTick) {
      _loadData(quiet: true);
    }
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _loadData({bool quiet = false}) async {
    if (!quiet) setState(() => _loading = true);
    try {
      final results = await Future.wait([
        client.approval.listRequests(
          status: _statusFilter,
          agentName: _agentFilter.trim().isEmpty ? null : _agentFilter.trim(),
          limit: 120,
        ),
        client.approval.listAudit(limit: 200),
      ]);
      if (!mounted) return;
      setState(() {
        _requests = results[0] as List<ActionRequest>;
        _auditEntries = results[1] as List<AuditEntry>;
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

  Future<void> _verifyIntegrity() async {
    setState(() => _verifying = true);
    try {
      final res = await client.approval.verifyAuditChain();
      if (!mounted) return;
      setState(() => _verification = res);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Verification failed: $e')),
      );
    } finally {
      if (mounted) setState(() => _verifying = false);
    }
  }

  void _showRequestDetail(ActionRequest req) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            StatusPill(status: req.status, compact: true),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Request #${req.id}',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
        content: SizedBox(
          width: 520,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  req.humanSummary,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14.5,
                  ),
                ),
                const SizedBox(height: 12),
                _kv('Agent', req.agentName),
                _kv('Tool', req.toolName),
                _kv('Risk Score', '${req.riskScore}/100'),
                _kv('Policy', req.matchedPolicyName ?? 'Fail-safe default'),
                _kv('Decided By', req.decidedBy ?? '—'),
                _kv('Reason', req.decisionReason ?? '—'),
                _kv('Created', formatDateTime(req.createdAt)),
                if (req.decidedAt != null)
                  _kv('Decided', formatDateTime(req.decidedAt!)),
                const SizedBox(height: 12),
                const Text(
                  'PAYLOAD',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                    color: GatekeepColors.textMuted,
                  ),
                ),
                const SizedBox(height: 6),
                HighlightedPayload(payload: req.payloadJson, maxLines: 18),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _kv(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96,
            child: Text(
              label,
              style: const TextStyle(
                color: GatekeepColors.textMuted,
                fontSize: 12.5,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GatekeepTheme.mono(
                fontSize: 12,
                color: GatekeepColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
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
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 10,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'History & Audit Trail',
                        style:
                            TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Append-only, SHA-256 hash-chained & tamper-evident event log.',
                        style: TextStyle(
                          color: GatekeepColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton.icon(
                    onPressed: _verifying ? null : _verifyIntegrity,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: GatekeepColors.emerald,
                      foregroundColor: const Color(0xFF03140E),
                    ),
                    icon: _verifying
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Color(0xFF03140E),
                            ),
                          )
                        : const Icon(Icons.verified_user_rounded, size: 17),
                    label: const Text(
                      'Verify Integrity',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              if (_verification != null) ...[
                const SizedBox(height: 12),
                _buildVerificationBanner(_verification!),
              ],
              const SizedBox(height: 12),
              TabBar(
                controller: _tabs,
                indicatorColor: GatekeepColors.cyan,
                labelColor: GatekeepColors.cyan,
                unselectedLabelColor: GatekeepColors.textSecondary,
                tabs: [
                  Tab(text: 'Action History (${_requests.length})'),
                  Tab(text: 'Hash Chain (${_auditEntries.length})'),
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
                      title: 'Error loading logs',
                      subtitle: _error!,
                      action: ElevatedButton(
                        onPressed: _loadData,
                        child: const Text('Retry'),
                      ),
                    )
                  : TabBarView(
                      controller: _tabs,
                      children: [
                        _buildHistoryTab(),
                        _buildChainTab(),
                      ],
                    ),
        ),
      ],
    );
  }

  Widget _buildVerificationBanner(AuditVerificationResult res) {
    final ok = res.valid;
    final color = ok ? GatekeepColors.emerald : GatekeepColors.crimson;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            ok ? Icons.check_circle_rounded : Icons.warning_amber_rounded,
            color: color,
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ok
                      ? 'INTEGRITY VERIFIED — ${res.totalEntries} entries cryptographically intact'
                      : 'TAMPERING DETECTED at entry #${res.brokenAtEntryId}',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                    color: color,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  ok
                      ? 'Latest SHA-256 head: ${res.latestHash ?? 'genesis'}'
                      : (res.brokenReason ?? 'Hash mismatch detected.'),
                  style: GatekeepTheme.mono(
                    fontSize: 11,
                    color: GatekeepColors.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ChoiceChip(
              label: const Text('All'),
              selected: _statusFilter == null,
              onSelected: (_) {
                setState(() => _statusFilter = null);
                _loadData();
              },
            ),
            for (final status in ActionStatus.values)
              ChoiceChip(
                label: Text(status.name),
                selected: _statusFilter == status,
                onSelected: (_) {
                  setState(() => _statusFilter = status);
                  _loadData();
                },
              ),
            SizedBox(
              width: 190,
              height: 38,
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Filter by agent...',
                  prefixIcon: Icon(Icons.search_rounded, size: 16),
                  contentPadding: EdgeInsets.symmetric(horizontal: 10),
                ),
                style: const TextStyle(fontSize: 12.5),
                onSubmitted: (v) {
                  _agentFilter = v;
                  _loadData();
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_requests.isEmpty)
          const EmptyStateView(
            icon: Icons.inbox_rounded,
            title: 'No matching requests',
            subtitle: 'Try clearing the filter or fire a simulated action.',
          )
        else
          for (final req in _requests) ...[
            InkWell(
              onTap: () => _showRequestDetail(req),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: GatekeepColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: GatekeepColors.border),
                ),
                child: Row(
                  children: [
                    StatusPill(status: req.status, compact: true),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            req.humanSummary,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13.5,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${req.agentName}  •  ${req.toolName}  •  Risk ${req.riskScore}',
                            style: GatekeepTheme.mono(
                              fontSize: 11,
                              color: GatekeepColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      formatDateTime(req.createdAt),
                      style: GatekeepTheme.mono(
                        fontSize: 11,
                        color: GatekeepColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
      ],
    );
  }

  Widget _buildChainTab() {
    if (_auditEntries.isEmpty) {
      return const EmptyStateView(
        icon: Icons.link_rounded,
        title: 'No audit entries yet',
        subtitle: 'Every action event is appended here with a SHA-256 hash.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _auditEntries.length,
      itemBuilder: (context, index) {
        final entry = _auditEntries[index];
        final isBroken = _verification != null &&
            !_verification!.valid &&
            _verification!.brokenAtEntryId == entry.id;
        final color = isBroken
            ? GatekeepColors.crimson
            : switch (entry.eventType) {
                'approved' || 'auto_allowed' => GatekeepColors.emerald,
                'denied' || 'auto_blocked' => GatekeepColors.crimson,
                'expired' => GatekeepColors.violet,
                'approval_requested' => GatekeepColors.amber,
                _ => GatekeepColors.cyan,
              };

        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: GatekeepColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isBroken ? GatekeepColors.crimson : GatekeepColors.border,
              width: isBroken ? 1.6 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      entry.eventType.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: color,
                      ),
                    ),
                  ),
                  Text(
                    '#${entry.id}  •  req:${entry.requestId}  •  ${entry.actor}',
                    style: GatekeepTheme.mono(
                      fontSize: 11,
                      color: GatekeepColors.textSecondary,
                    ),
                  ),
                  Text(
                    formatDateTime(entry.timestamp),
                    style: GatekeepTheme.mono(
                      fontSize: 11,
                      color: GatekeepColors.textMuted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                entry.detailJson,
                style: GatekeepTheme.mono(
                  fontSize: 11.5,
                  color: GatekeepColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF05080E),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PREV: ${entry.previousHash}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GatekeepTheme.mono(
                        fontSize: 10,
                        color: GatekeepColors.textMuted,
                      ),
                    ),
                    Text(
                      'HASH: ${entry.entryHash}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GatekeepTheme.mono(
                        fontSize: 10,
                        color: GatekeepColors.emerald,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
