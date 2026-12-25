// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:gatekeep_client/gatekeep_client.dart';

import '../theme/gatekeep_theme.dart';
import '../widgets/status_widgets.dart';

/// Live Approval Queue showing incoming agent action requests, countdown
/// timers, highlighted payloads, risk gauges, and Approve / Deny controls.
class QueueScreen extends StatelessWidget {
  final List<ActionRequest> pending;
  final List<ActionRequest> recentlyResolved;
  final bool loading;
  final String? errorMessage;
  final Future<void> Function(int requestId, bool approve, String? reason)
      onDecide;
  final VoidCallback onOpenSimulator;
  final VoidCallback onRefresh;

  const QueueScreen({
    super.key,
    required this.pending,
    required this.recentlyResolved,
    required this.loading,
    required this.errorMessage,
    required this.onDecide,
    required this.onOpenSimulator,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (loading && pending.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null && pending.isEmpty) {
      return EmptyStateView(
        icon: Icons.cloud_off_rounded,
        title: 'Could not load queue',
        subtitle: errorMessage!,
        action: ElevatedButton.icon(
          onPressed: onRefresh,
          icon: const Icon(Icons.refresh_rounded),
          label: const Text('Retry'),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Live Approval Queue',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    pending.isEmpty
                        ? 'All clear — waiting for intercepted AI agent actions'
                        : '${pending.length} action${pending.length == 1 ? '' : 's'} held open awaiting human sign-off',
                    style: const TextStyle(
                      color: GatekeepColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            OutlinedButton.icon(
              onPressed: onOpenSimulator,
              icon: const Icon(Icons.science_rounded, size: 16),
              label: const Text('Simulate'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (pending.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: EmptyStateView(
              icon: Icons.verified_user_rounded,
              title: 'No pending approvals',
              subtitle:
                  'Run demo/rogue_agent.py or click below to fire a simulated AI agent request and watch a live card pop up here instantly.',
              action: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: GatekeepColors.cyan,
                  foregroundColor: const Color(0xFF041016),
                ),
                onPressed: onOpenSimulator,
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Open Action Simulator'),
              ),
            ),
          )
        else
          for (final req in pending) ...[
            _PendingActionCard(
              key: ValueKey('pending-${req.id}'),
              request: req,
              onDecide: onDecide,
            ),
            const SizedBox(height: 14),
          ],
        if (recentlyResolved.isNotEmpty) ...[
          const SizedBox(height: 20),
          Row(
            children: [
              const Icon(
                Icons.history_rounded,
                size: 16,
                color: GatekeepColors.textMuted,
              ),
              const SizedBox(width: 6),
              Text(
                'RECENTLY DECIDED (${recentlyResolved.length})',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                  color: GatekeepColors.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (final req in recentlyResolved.take(5)) ...[
            _ResolvedFlashCard(
              key: ValueKey('resolved-${req.id}-${req.status.name}'),
              request: req,
            ),
            const SizedBox(height: 10),
          ],
        ],
      ],
    );
  }
}

class _PendingActionCard extends StatefulWidget {
  final ActionRequest request;
  final Future<void> Function(int requestId, bool approve, String? reason)
      onDecide;

  const _PendingActionCard({
    super.key,
    required this.request,
    required this.onDecide,
  });

  @override
  State<_PendingActionCard> createState() => _PendingActionCardState();
}

class _PendingActionCardState extends State<_PendingActionCard> {
  bool _busy = false;

  Future<void> _approve() async {
    setState(() => _busy = true);
    try {
      await widget.onDecide(widget.request.id!, true, 'Approved by human operator');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _denyWithReason() async {
    final controller = TextEditingController(text: 'Blocked by Human');
    final presets = [
      'Blocked by Human',
      'Destructive operation rejected',
      'Amount exceeds policy limit',
      'Verify with team lead first',
    ];

    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.block_rounded, color: GatekeepColors.crimson),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Deny Request #${widget.request.id}',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.request.humanSummary,
              style: const TextStyle(
                color: GatekeepColors.textSecondary,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: controller,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Reason (sent back to AI agent)',
                hintText: 'Blocked by Human',
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final p in presets)
                  ActionChip(
                    label: Text(p, style: const TextStyle(fontSize: 11.5)),
                    onPressed: () => controller.text = p,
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
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: GatekeepColors.crimson,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            icon: const Icon(Icons.block_rounded, size: 16),
            label: const Text('Deny & Block'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (reason == null) return;
    setState(() => _busy = true);
    try {
      await widget.onDecide(widget.request.id!, false, reason);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final req = widget.request;
    final riskColor = GatekeepColors.riskColor(req.riskScore);
    final isWide = MediaQuery.of(context).size.width >= 600;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
      tween: Tween(begin: 0, end: 1),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 18 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: GatekeepColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: riskColor.withValues(alpha: 0.6),
            width: 1.4,
          ),
          boxShadow: [
            BoxShadow(
              color: riskColor.withValues(alpha: 0.12),
              blurRadius: 22,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      StatusPill(status: req.status),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: GatekeepColors.surfaceAlt,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: GatekeepColors.border),
                        ),
                        child: Text(
                          req.agentName,
                          style: GatekeepTheme.mono(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: GatekeepColors.cyan,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: GatekeepColors.surfaceAlt,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          req.toolName,
                          style: GatekeepTheme.mono(
                            fontSize: 11.5,
                            color: GatekeepColors.textSecondary,
                          ),
                        ),
                      ),
                      if (req.isSimulated)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: GatekeepColors.violetSoft,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'SIMULATED',
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              color: GatekeepColors.violet,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                RiskBadge(score: req.riskScore),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              req.humanSummary,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                height: 1.35,
              ),
            ),
            if (req.matchedPolicyName != null) ...[
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(
                    Icons.policy_rounded,
                    size: 14,
                    color: GatekeepColors.textMuted,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Policy: ${req.matchedPolicyName}  •  Request #${req.id}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: GatekeepColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            HighlightedPayload(payload: req.payloadJson),
            const SizedBox(height: 14),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                if (req.expiresAt != null)
                  CountdownTimerBadge(
                    expiresAt: req.expiresAt!,
                    createdAt: req.createdAt,
                  )
                else
                  Text(
                    'Created ${formatShortTime(req.createdAt)}',
                    style: GatekeepTheme.mono(
                      fontSize: 11,
                      color: GatekeepColors.textMuted,
                    ),
                  ),
                if (isWide)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ElevatedButton.icon(
                        onPressed: _busy ? null : _denyWithReason,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: GatekeepColors.crimson,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 13,
                          ),
                        ),
                        icon: const Icon(Icons.block_rounded, size: 18),
                        label: const Text(
                          'Deny',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: _busy ? null : _approve,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: GatekeepColors.emerald,
                          foregroundColor: const Color(0xFF03140E),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 13,
                          ),
                        ),
                        icon: const Icon(Icons.check_circle_rounded, size: 18),
                        label: const Text(
                          'Approve',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            if (!isWide) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _busy ? null : _denyWithReason,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: GatekeepColors.crimson,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      icon: const Icon(Icons.block_rounded, size: 18),
                      label: const Text(
                        'Deny',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _busy ? null : _approve,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: GatekeepColors.emerald,
                        foregroundColor: const Color(0xFF03140E),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      icon: const Icon(Icons.check_circle_rounded, size: 18),
                      label: const Text(
                        'Approve',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ResolvedFlashCard extends StatelessWidget {
  final ActionRequest request;

  const _ResolvedFlashCard({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    final accent = switch (request.status) {
      ActionStatus.approved => GatekeepColors.emerald,
      ActionStatus.autoAllowed => GatekeepColors.cyan,
      ActionStatus.expired => GatekeepColors.violet,
      _ => GatekeepColors.crimson,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          StatusPill(status: request.status, compact: true),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  request.humanSummary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${request.decisionReason ?? ''}  •  ${request.decidedBy ?? ''}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: GatekeepColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            formatShortTime(request.decidedAt ?? request.createdAt),
            style: GatekeepTheme.mono(
              fontSize: 11,
              color: GatekeepColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
