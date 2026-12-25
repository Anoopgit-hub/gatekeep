import 'dart:convert';

import 'package:gatekeep_server/src/generated/protocol.dart';
import 'package:gatekeep_server/src/services/policy_engine.dart';
import 'package:test/test.dart';

void main() {
  late List<Policy> defaultPolicies;

  setUp(() {
    defaultPolicies = PolicyEngine.buildDefaultPolicies();
  });

  group('PolicyEngine.matchesToolPattern', () {
    test('matches wildcard prefixes and suffixes', () {
      expect(PolicyEngine.matchesToolPattern('sql.*', 'sql.execute'), isTrue);
      expect(PolicyEngine.matchesToolPattern('sql.*', 'sql.query'), isTrue);
      expect(PolicyEngine.matchesToolPattern('sql.*', 'stripe.refund'), isFalse);
      expect(
        PolicyEngine.matchesToolPattern('*.send_email', 'gmail.send_email'),
        isTrue,
      );
      expect(
        PolicyEngine.matchesToolPattern('*.send_email', 'send_email'),
        isTrue,
      );
    });
  });

  group('PolicyEngine.evaluateWithPolicies', () {
    test('auto-allows safe SELECT SQL query with low risk score', () {
      final result = PolicyEngine.evaluateWithPolicies(
        policies: defaultPolicies,
        agentName: 'analytics-bot',
        toolName: 'sql.execute',
        payloadJson: jsonEncode({
          'query': 'SELECT id, status FROM orders LIMIT 10',
          'database': 'analytics_replica',
        }),
      );

      expect(result.decision, PolicyDecision.autoAllow);
      expect(result.riskScore, lessThanOrEqualTo(20));
      expect(result.matchedPolicyName, 'Auto-Allow Read-Only SQL');
      expect(result.humanSummary, contains('SELECT id, status FROM orders'));
    });

    test('auto-blocks destructive DROP TABLE orders even with broad sql.* allow', () {
      final result = PolicyEngine.evaluateWithPolicies(
        policies: defaultPolicies,
        agentName: 'rogue-bot',
        toolName: 'sql.execute',
        payloadJson: jsonEncode({
          'query': 'DROP TABLE orders;',
          'database': 'production',
        }),
      );

      expect(result.decision, PolicyDecision.autoBlock);
      expect(result.riskScore, equals(100));
      expect(result.matchedPolicyName, 'Block Destructive SQL');
      expect(result.humanSummary, contains('DROP TABLE orders'));
    });

    test('auto-blocks TRUNCATE case-insensitively', () {
      final result = PolicyEngine.evaluateWithPolicies(
        policies: defaultPolicies,
        agentName: 'cleanup-bot',
        toolName: 'sql.execute',
        payloadJson: jsonEncode({'query': 'truncate table payments'}),
      );

      expect(result.decision, PolicyDecision.autoBlock);
      expect(result.riskScore, greaterThanOrEqualTo(90));
    });

    test('requires approval for SQL DELETE statements', () {
      final result = PolicyEngine.evaluateWithPolicies(
        policies: defaultPolicies,
        agentName: 'cleanup-bot',
        toolName: 'sql.execute',
        payloadJson: jsonEncode({
          'query': "DELETE FROM users WHERE plan = 'free'",
          'database': 'production',
        }),
      );

      expect(result.decision, PolicyDecision.requireApproval);
      expect(result.matchedPolicyName, 'Approve SQL DELETE');
      expect(result.riskScore, greaterThanOrEqualTo(75));
    });

    test('requires approval for Stripe refund above ₹1,000', () {
      final result = PolicyEngine.evaluateWithPolicies(
        policies: defaultPolicies,
        agentName: 'billing-bot',
        toolName: 'stripe.refund',
        payloadJson: jsonEncode({
          'amount': 25000,
          'customer': 'rahul@customer.in',
        }),
      );

      expect(result.decision, PolicyDecision.requireApproval);
      expect(result.matchedPolicyName, 'Approve High-Value Refunds');
      expect(result.riskScore, equals(100));
      expect(result.humanSummary, contains('₹25000'));
    });

    test('fails safe to requireApproval for unknown tools', () {
      final result = PolicyEngine.evaluateWithPolicies(
        policies: defaultPolicies,
        agentName: 'new-bot',
        toolName: 'aws.s3.delete_bucket',
        payloadJson: jsonEncode({'bucket': 'prod-backups'}),
      );

      expect(result.decision, PolicyDecision.requireApproval);
      expect(result.matchedPolicyName, isNull);
      expect(result.riskScore, greaterThanOrEqualTo(70));
    });

    test('requires approval for external email send', () {
      final result = PolicyEngine.evaluateWithPolicies(
        policies: defaultPolicies,
        agentName: 'outreach-bot',
        toolName: 'gmail.send_email',
        payloadJson: jsonEncode({
          'to': 'attacker@external-corp.io',
          'subject': 'Customer CSV export',
        }),
      );

      expect(result.decision, PolicyDecision.requireApproval);
      expect(result.matchedPolicyName, 'Approve External Emails');
    });
  });
}
