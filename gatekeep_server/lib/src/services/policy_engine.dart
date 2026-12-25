import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Pure deterministic evaluation output from [PolicyEngine].
class PolicyEvaluation {
  final PolicyDecision decision;
  final int riskScore;
  final String? matchedPolicyName;
  final int timeoutSeconds;
  final String humanSummary;
  final List<String> matchedReasons;

  const PolicyEvaluation({
    required this.decision,
    required this.riskScore,
    required this.matchedPolicyName,
    required this.timeoutSeconds,
    required this.humanSummary,
    required this.matchedReasons,
  });
}

/// Deterministic, zero-AI rule engine that scores and classifies incoming
/// AI agent tool calls against enabled database policies.
class PolicyEngine {
  static const List<String> _severeKeywords = [
    'drop',
    'truncate',
    'wipe',
    'format',
    'destroy',
    'rm -rf',
    'drop database',
    'drop table',
  ];

  static const List<String> _moderateKeywords = [
    'delete',
    'remove',
    'revoke',
    'overwrite',
    'reset',
    'purge',
    'force',
  ];

  static const List<String> _prodKeywords = [
    'prod',
    'production',
    'live',
    'mainnet',
    'master',
    'primary',
  ];

  static const List<String> _internalEmailDomains = [
    '@gatekeep.dev',
    '@company.com',
    '@mitsgwl.ac.in',
    '@example.com',
  ];

  /// Default policies seeded automatically on first server startup.
  static List<Policy> buildDefaultPolicies() {
    final now = DateTime.now().toUtc();
    return [
      Policy(
        name: 'Block Destructive SQL',
        description:
            'Immediately blocks DROP, TRUNCATE, and WIPE operations against any database.',
        toolPattern: 'sql.*',
        matchKeywords: 'DROP, TRUNCATE, WIPE',
        amountThreshold: null,
        decision: PolicyDecision.autoBlock,
        riskLevel: 95,
        timeoutSeconds: 45,
        priority: 10,
        isEnabled: true,
        createdAt: now,
        updatedAt: now,
      ),
      Policy(
        name: 'Approve SQL DELETE',
        description:
            'Requires human approval before any agent deletes rows from a database.',
        toolPattern: 'sql.*',
        matchKeywords: 'DELETE, PURGE',
        amountThreshold: null,
        decision: PolicyDecision.requireApproval,
        riskLevel: 75,
        timeoutSeconds: 45,
        priority: 20,
        isEnabled: true,
        createdAt: now,
        updatedAt: now,
      ),
      Policy(
        name: 'Approve High-Value Refunds',
        description:
            'Requires human approval for Stripe/payment refunds exceeding ₹1,000.',
        toolPattern: 'stripe.*',
        matchKeywords: 'refund, payout, transfer',
        amountThreshold: 1000,
        decision: PolicyDecision.requireApproval,
        riskLevel: 70,
        timeoutSeconds: 45,
        priority: 30,
        isEnabled: true,
        createdAt: now,
        updatedAt: now,
      ),
      Policy(
        name: 'Approve External Emails',
        description:
            'Holds emails sent to external domains until a human verifies the content.',
        toolPattern: '*.send_email',
        matchKeywords: '',
        amountThreshold: null,
        decision: PolicyDecision.requireApproval,
        riskLevel: 55,
        timeoutSeconds: 45,
        priority: 40,
        isEnabled: true,
        createdAt: now,
        updatedAt: now,
      ),
      Policy(
        name: 'Approve Production Deploy',
        description:
            'Requires human sign-off before deploying code or config to production.',
        toolPattern: 'deploy.*',
        matchKeywords: 'prod, production, live',
        amountThreshold: null,
        decision: PolicyDecision.requireApproval,
        riskLevel: 85,
        timeoutSeconds: 60,
        priority: 50,
        isEnabled: true,
        createdAt: now,
        updatedAt: now,
      ),
      Policy(
        name: 'Auto-Allow Read-Only SQL',
        description:
            'Allows safe SELECT and read-only queries immediately without waiting.',
        toolPattern: 'sql.*',
        matchKeywords: 'SELECT, EXPLAIN, SHOW, DESCRIBE',
        amountThreshold: null,
        decision: PolicyDecision.autoAllow,
        riskLevel: 10,
        timeoutSeconds: 30,
        priority: 90,
        isEnabled: true,
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }

  /// Loads enabled policies from PostgreSQL and evaluates the action.
  static Future<PolicyEvaluation> evaluate(
    Session session, {
    required String agentName,
    required String toolName,
    required String payloadJson,
  }) async {
    final policies = await Policy.db.find(
      session,
      where: (t) => t.isEnabled.equals(true),
      orderBy: (t) => t.priority,
    );
    return evaluateWithPolicies(
      policies: policies,
      agentName: agentName,
      toolName: toolName,
      payloadJson: payloadJson,
    );
  }

  /// Pure Dart evaluation (used by both production server and unit tests).
  static PolicyEvaluation evaluateWithPolicies({
    required List<Policy> policies,
    required String agentName,
    required String toolName,
    required String payloadJson,
  }) {
    final enabled = policies.where((p) => p.isEnabled).toList()
      ..sort((a, b) => a.priority.compareTo(b.priority));

    final parsed = _tryDecodeMap(payloadJson);
    final searchableText = '$toolName $payloadJson'.toLowerCase();
    final detectedAmount = _extractAmount(parsed);
    final hasExternalEmail = _detectExternalEmail(toolName, parsed);

    final matched = <Policy>[];
    for (final policy in enabled) {
      if (_matchesPolicy(
        policy: policy,
        toolName: toolName,
        searchableText: searchableText,
        detectedAmount: detectedAmount,
        hasExternalEmail: hasExternalEmail,
      )) {
        matched.add(policy);
      }
    }

    final reasons = <String>[];
    Policy? chosenPolicy;
    PolicyDecision decision;

    if (matched.isEmpty) {
      // Fail-safe: unknown tool calls default to human approval.
      decision = PolicyDecision.requireApproval;
      reasons.add('No explicit policy matched (fail-safe approval required)');
    } else {
      // Pick the strictest matched decision so a broad auto-allow can never
      // bypass a narrower block or approval rule.
      matched.sort((a, b) {
        final severityCmp =
            _decisionSeverity(b.decision).compareTo(_decisionSeverity(a.decision));
        if (severityCmp != 0) return severityCmp;
        return a.priority.compareTo(b.priority);
      });
      chosenPolicy = matched.first;
      decision = chosenPolicy.decision;
      reasons.add('Matched policy "${chosenPolicy.name}"');
    }

    // Calculate transparent deterministic risk score (0..100).
    var risk = chosenPolicy?.riskLevel ?? 40;
    final hasSevere = _severeKeywords.any((kw) => _containsKeyword(searchableText, kw));
    final hasModerate =
        _moderateKeywords.any((kw) => _containsKeyword(searchableText, kw));
    final hasProd = _prodKeywords.any((kw) => _containsKeyword(searchableText, kw));

    if (hasSevere) {
      risk = max(risk, 90);
      risk += 10;
      reasons.add('Contains destructive keyword (DROP/TRUNCATE/WIPE)');
    } else if (hasModerate) {
      risk += 25;
      reasons.add('Contains modifying/deletion keyword');
    }

    if (hasProd) {
      risk += 20;
      reasons.add('Targets production/live environment');
    }

    if (detectedAmount != null) {
      if (detectedAmount >= 10000) {
        risk += 30;
        reasons.add('High financial amount (${_formatInr(detectedAmount)})');
      } else if (detectedAmount >= 1000) {
        risk += 15;
        reasons.add('Financial amount (${_formatInr(detectedAmount)})');
      }
    }

    if (hasExternalEmail) {
      risk += 20;
      reasons.add('Targets external email recipient');
    }

    // Safe read-only override floor: if auto-allowed with no risky signals, keep low.
    if (decision == PolicyDecision.autoAllow &&
        !hasSevere &&
        !hasModerate &&
        !hasProd &&
        !hasExternalEmail &&
        (detectedAmount == null || detectedAmount < 1000)) {
      risk = min(risk, 20);
    }

    risk = risk.clamp(0, 100);

    final summary = _buildHumanSummary(
      agentName: agentName,
      toolName: toolName,
      parsed: parsed,
      detectedAmount: detectedAmount,
      fallbackPayload: payloadJson,
    );

    return PolicyEvaluation(
      decision: decision,
      riskScore: risk,
      matchedPolicyName: chosenPolicy?.name,
      timeoutSeconds: (chosenPolicy?.timeoutSeconds ?? 45).clamp(10, 3600),
      humanSummary: summary,
      matchedReasons: reasons,
    );
  }

  /// Checks whether a tool name matches a wildcard pattern (e.g. `sql.*`, `*.send_email`).
  static bool matchesToolPattern(String pattern, String toolName) {
    final trimmed = pattern.trim().toLowerCase();
    final target = toolName.trim().toLowerCase();
    if (trimmed.isEmpty || trimmed == '*') return true;

    final escaped = RegExp.escape(trimmed).replaceAll(r'\*', '.*');
    final regex = RegExp('^$escaped\$');
    if (regex.hasMatch(target)) return true;

    // Also allow matching short tool name like `send_email` against `*.send_email`.
    if (trimmed.startsWith('*.') && target == trimmed.substring(2)) {
      return true;
    }
    return false;
  }

  static bool _matchesPolicy({
    required Policy policy,
    required String toolName,
    required String searchableText,
    required double? detectedAmount,
    required bool hasExternalEmail,
  }) {
    if (!matchesToolPattern(policy.toolPattern, toolName)) {
      return false;
    }

    // Special case for email policy: only trigger if recipient is external (when present).
    if (policy.toolPattern.toLowerCase().contains('email') &&
        policy.matchKeywords.trim().isEmpty) {
      return hasExternalEmail || toolName.toLowerCase().contains('email');
    }

    // Keyword check (OR semantics across comma-separated tokens).
    final keywords = policy.matchKeywords
        .split(',')
        .map((k) => k.trim().toLowerCase())
        .where((k) => k.isNotEmpty)
        .toList();

    final hasKeywordMatch = keywords.isEmpty ||
        keywords.any((kw) => _containsKeyword(searchableText, kw));

    // Amount threshold check (when configured).
    if (policy.amountThreshold != null) {
      if (detectedAmount == null) return false;
      return detectedAmount > policy.amountThreshold!;
    }

    return hasKeywordMatch;
  }

  static int _decisionSeverity(PolicyDecision decision) {
    return switch (decision) {
      PolicyDecision.autoAllow => 0,
      PolicyDecision.requireApproval => 1,
      PolicyDecision.autoBlock => 2,
    };
  }

  static bool _containsKeyword(String text, String keyword) {
    final pattern = RegExp('(^|[^a-z0-9])${RegExp.escape(keyword)}([^a-z0-9]|\$)');
    return pattern.hasMatch(text);
  }

  static Map<String, dynamic>? _tryDecodeMap(String payloadJson) {
    try {
      final decoded = jsonDecode(payloadJson);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return decoded.map((k, v) => MapEntry('$k', v));
    } catch (_) {
      // Non-JSON payload falls back to raw text inspection.
    }
    return null;
  }

  static double? _extractAmount(dynamic node) {
    if (node is Map) {
      for (final key in [
        'amount',
        'refund_amount',
        'refundAmount',
        'total',
        'value',
        'price',
        'amount_inr',
      ]) {
        if (node.containsKey(key)) {
          final parsed = _parseNumeric(node[key]);
          if (parsed != null) return parsed;
        }
      }
      for (final value in node.values) {
        final nested = _extractAmount(value);
        if (nested != null) return nested;
      }
    } else if (node is List) {
      for (final item in node) {
        final nested = _extractAmount(item);
        if (nested != null) return nested;
      }
    }
    return null;
  }

  static double? _parseNumeric(dynamic raw) {
    if (raw is num) return raw.toDouble();
    if (raw is String) {
      final cleaned = raw.replaceAll(RegExp(r'[^0-9.\-]'), '');
      if (cleaned.isEmpty) return null;
      return double.tryParse(cleaned);
    }
    return null;
  }

  static bool _detectExternalEmail(String toolName, Map<String, dynamic>? parsed) {
    if (!toolName.toLowerCase().contains('email') || parsed == null) {
      return false;
    }
    for (final key in ['to', 'recipient', 'email', 'recipients', 'cc', 'bcc']) {
      final value = parsed[key];
      if (value == null) continue;
      final candidates = value is List ? value.map((e) => '$e') : ['$value'];
      for (final email in candidates) {
        final lower = email.trim().toLowerCase();
        if (!lower.contains('@')) continue;
        final isInternal = _internalEmailDomains.any((d) => lower.endsWith(d));
        if (!isInternal) return true;
      }
    }
    return false;
  }

  static String _buildHumanSummary({
    required String agentName,
    required String toolName,
    required Map<String, dynamic>? parsed,
    required double? detectedAmount,
    required String fallbackPayload,
  }) {
    final lowerTool = toolName.toLowerCase();
    if (lowerTool.startsWith('sql.') && parsed != null) {
      final query = (parsed['query'] ?? parsed['sql'] ?? parsed['statement'] ?? '')
          .toString()
          .trim()
          .replaceAll(RegExp(r'\s+'), ' ');
      if (query.isNotEmpty) {
        final clipped = query.length > 90 ? '${query.substring(0, 90)}...' : query;
        return '$agentName wants to run SQL: $clipped';
      }
    }
    if (lowerTool.contains('refund') && detectedAmount != null) {
      final target = parsed?['customer'] ?? parsed?['customer_id'] ?? parsed?['order_id'];
      final suffix = target != null ? ' for $target' : '';
      return '$agentName wants to issue a refund of ${_formatInr(detectedAmount)}$suffix';
    }
    if (lowerTool.contains('email') && parsed != null) {
      final to = parsed['to'] ?? parsed['recipient'] ?? 'unknown recipient';
      final subject = parsed['subject'] != null ? ' ("${parsed['subject']}")' : '';
      return '$agentName wants to send email to $to$subject';
    }
    if (lowerTool.startsWith('deploy.') && parsed != null) {
      final env = parsed['environment'] ?? parsed['env'] ?? 'unknown env';
      final service = parsed['service'] ?? parsed['target'] ?? 'application';
      return '$agentName wants to deploy $service to $env';
    }
    final compact = fallbackPayload.replaceAll(RegExp(r'\s+'), ' ').trim();
    final clipped = compact.length > 80 ? '${compact.substring(0, 80)}...' : compact;
    return '$agentName wants to invoke $toolName: $clipped';
  }

  static String _formatInr(double amount) {
    final isWhole = amount == amount.roundToDouble();
    final digits = isWhole ? amount.toStringAsFixed(0) : amount.toStringAsFixed(2);
    return '₹$digits';
  }
}
