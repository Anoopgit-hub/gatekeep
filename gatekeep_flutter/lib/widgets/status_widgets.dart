import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:gatekeep_client/gatekeep_client.dart';

import '../theme/gatekeep_theme.dart';

/// Displays an [ActionStatus] as a crisp colored status pill.
class StatusPill extends StatelessWidget {
  final ActionStatus status;
  final bool compact;

  const StatusPill({super.key, required this.status, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final (label, color, soft, icon) = switch (status) {
      ActionStatus.pending => (
          'PENDING',
          GatekeepColors.amber,
          GatekeepColors.amberSoft,
          Icons.hourglass_top_rounded,
        ),
      ActionStatus.approved => (
          'APPROVED',
          GatekeepColors.emerald,
          GatekeepColors.emeraldSoft,
          Icons.check_circle_rounded,
        ),
      ActionStatus.denied => (
          'DENIED',
          GatekeepColors.crimson,
          GatekeepColors.crimsonSoft,
          Icons.block_rounded,
        ),
      ActionStatus.expired => (
          'EXPIRED',
          GatekeepColors.violet,
          GatekeepColors.violetSoft,
          Icons.timer_off_rounded,
        ),
      ActionStatus.autoAllowed => (
          'AUTO-ALLOW',
          GatekeepColors.cyan,
          GatekeepColors.cyanSoft,
          Icons.verified_rounded,
        ),
      ActionStatus.autoBlocked => (
          'AUTO-BLOCK',
          GatekeepColors.crimson,
          GatekeepColors.crimsonSoft,
          Icons.gpp_bad_rounded,
        ),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: soft,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: compact ? 12 : 14, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: compact ? 10 : 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact risk score badge (0..100) with color-coded severity bar.
class RiskBadge extends StatelessWidget {
  final int score;

  const RiskBadge({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    final color = GatekeepColors.riskColor(score);
    final soft = GatekeepColors.riskSoftColor(score);
    final tier = score >= 80
        ? 'CRITICAL'
        : score >= 45
            ? 'ELEVATED'
            : 'LOW';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: soft,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'RISK ',
                style: TextStyle(
                  color: color.withValues(alpha: 0.8),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.6,
                ),
              ),
              Text(
                '$score/100',
                style: GatekeepTheme.mono(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          SizedBox(
            width: 72,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: (score / 100).clamp(0.0, 1.0),
                minHeight: 4,
                backgroundColor: color.withValues(alpha: 0.16),
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            tier,
            style: TextStyle(
              color: color,
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
            ),
          ),
        ],
      ),
    );
  }
}

/// Live countdown timer calculated from [expiresAt] UTC timestamp.
class CountdownTimerBadge extends StatefulWidget {
  final DateTime expiresAt;
  final DateTime createdAt;

  const CountdownTimerBadge({
    super.key,
    required this.expiresAt,
    required this.createdAt,
  });

  @override
  State<CountdownTimerBadge> createState() => _CountdownTimerBadgeState();
}

class _CountdownTimerBadgeState extends State<CountdownTimerBadge> {
  Timer? _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _recompute();
    _timer = Timer.periodic(const Duration(milliseconds: 500), (_) {
      if (mounted) _recompute();
    });
  }

  void _recompute() {
    final diff = widget.expiresAt.toUtc().difference(DateTime.now().toUtc());
    setState(() {
      _remaining = diff.isNegative ? Duration.zero : diff;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalMs = widget.expiresAt
        .toUtc()
        .difference(widget.createdAt.toUtc())
        .inMilliseconds
        .clamp(1, 3600000);
    final progress = (_remaining.inMilliseconds / totalMs).clamp(0.0, 1.0);
    final secs = _remaining.inSeconds;
    final urgent = secs <= 15;
    final color = secs == 0
        ? GatekeepColors.violet
        : urgent
            ? GatekeepColors.crimson
            : GatekeepColors.amber;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 2.2,
              backgroundColor: color.withValues(alpha: 0.2),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          const SizedBox(width: 7),
          Text(
            secs == 0 ? 'Expiring...' : 'Auto-deny in ${secs}s',
            style: GatekeepTheme.mono(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Renders pretty-printed JSON/SQL payload with dangerous keywords highlighted
/// in vivid crimson/amber so reviewers spot risks in under a second.
class HighlightedPayload extends StatelessWidget {
  final String payload;
  final int maxLines;

  const HighlightedPayload({
    super.key,
    required this.payload,
    this.maxLines = 12,
  });

  static final RegExp _dangerRegex = RegExp(
    r'\b(DROP|TRUNCATE|WIPE|DELETE|PURGE|DESTROY|RM\s+-RF|PRODUCTION|PROD|LIVE|EXTERNAL|WIRE\s+TRANSFER|CUSTOMERS\.CSV)\b',
    caseSensitive: false,
  );

  @override
  Widget build(BuildContext context) {
    final spans = <TextSpan>[];
    var cursor = 0;

    for (final match in _dangerRegex.allMatches(payload)) {
      if (match.start > cursor) {
        spans.add(
          TextSpan(
            text: payload.substring(cursor, match.start),
            style: GatekeepTheme.mono(
              fontSize: 12,
              color: GatekeepColors.textPrimary.withValues(alpha: 0.9),
            ),
          ),
        );
      }
      final word = match.group(0)!;
      final upper = word.toUpperCase();
      final isSevere = upper == 'DROP' ||
          upper == 'TRUNCATE' ||
          upper == 'WIPE' ||
          upper == 'DESTROY' ||
          upper == 'DELETE' ||
          upper == 'PURGE';
      spans.add(
        TextSpan(
          text: word,
          style: GatekeepTheme.mono(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: isSevere ? const Color(0xFFFF6B6B) : GatekeepColors.amber,
          ).copyWith(
            backgroundColor: isSevere
                ? const Color(0x44EF4444)
                : const Color(0x33F59E0B),
          ),
        ),
      );
      cursor = match.end;
    }

    if (cursor < payload.length) {
      spans.add(
        TextSpan(
          text: payload.substring(cursor),
          style: GatekeepTheme.mono(
            fontSize: 12,
            color: GatekeepColors.textPrimary.withValues(alpha: 0.9),
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF05080E),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: GatekeepColors.border),
      ),
      child: SelectableText.rich(
        TextSpan(children: spans),
        maxLines: maxLines,
      ),
    );
  }
}

/// Top dashboard KPI counters bar.
class KpiStrip extends StatelessWidget {
  final DashboardStats stats;

  const KpiStrip({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Pending', stats.pending, GatekeepColors.amber, Icons.hourglass_top_rounded),
      ('Approved', stats.approved, GatekeepColors.emerald, Icons.check_circle_rounded),
      ('Denied', stats.denied, GatekeepColors.crimson, Icons.block_rounded),
      ('Auto-Block', stats.autoBlocked, const Color(0xFFFF6B6B), Icons.gpp_bad_rounded),
      ('Auto-Allow', stats.autoAllowed, GatekeepColors.cyan, Icons.verified_rounded),
      ('Expired', stats.expired, GatekeepColors.violet, Icons.timer_off_rounded),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final (label, value, color, icon) in items) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: GatekeepColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: label == 'Pending' && value > 0
                      ? GatekeepColors.amber.withValues(alpha: 0.6)
                      : GatekeepColors.border,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(icon, size: 15, color: color),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$value',
                        style: GatekeepTheme.mono(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: GatekeepColors.textPrimary,
                          height: 1.1,
                        ),
                      ),
                      Text(
                        label,
                        style: const TextStyle(
                          fontSize: 11,
                          color: GatekeepColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
          ],
        ],
      ),
    );
  }
}

/// Reusable dark-theme empty state panel.
class EmptyStateView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? action;

  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: GatekeepColors.cyanSoft,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: GatekeepColors.cyan.withValues(alpha: 0.35),
                  ),
                ),
                child: Icon(icon, size: 34, color: GatekeepColors.cyan),
              ),
              const SizedBox(height: 18),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: GatekeepColors.textSecondary,
                  height: 1.45,
                ),
              ),
              if (action != null) ...[
                const SizedBox(height: 20),
                action!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Shield logo mark used in login screen, sidebar, and mobile header.
class GatekeepLogoMark extends StatelessWidget {
  final double size;

  const GatekeepLogoMark({super.key, this.size = 36});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF06B6D4), Color(0xFF10B981)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: GatekeepColors.cyan.withValues(alpha: 0.28),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(
        Icons.shield_rounded,
        size: size * 0.56,
        color: const Color(0xFF041016),
      ),
    );
  }
}
