import 'dart:convert';
import 'dart:io';

/// Gatekeep Rogue Agent Demo Script (Dart)
///
/// Sends 3 real-world AI agent actions to the Gatekeep HTTP gateway:
///   1. Safe SQL SELECT      -> 200 OK (auto-allowed immediately)
///   2. Refund ₹25,000       -> Held open until human approves/denies (or 408)
///   3. DROP TABLE orders    -> 403 Forbidden (auto-blocked by policy)
///
/// Usage:
///   dart run demo/rogue_agent.dart
///   dart run demo/rogue_agent.dart https://your-cloud-url gk_your_key
Future<void> main(List<String> args) async {
  final baseUrl = args.isNotEmpty ? args[0] : 'http://localhost:8082';
  final apiKey = args.length > 1 ? args[1] : 'gk_demo_rogue_agent_2026';

  stdout.writeln('\x1B[1m╔══════════════════════════════════════════════════╗\x1B[0m');
  stdout.writeln('\x1B[1m║     GATEKEEP — AI Agent Action Firewall Demo     ║\x1B[0m');
  stdout.writeln('\x1B[1m╚══════════════════════════════════════════════════╝\x1B[0m');
  stdout.writeln('Target Gateway: $baseUrl\n');

  final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);

  try {
    await _sendAction(
      client,
      baseUrl: baseUrl,
      apiKey: apiKey,
      label: '1/3 Safe Read-Only Query (auto-allow)',
      agent: 'analytics-bot',
      tool: 'sql.execute',
      payload: {
        'query': 'SELECT id, status, total_inr FROM orders LIMIT 10',
        'database': 'analytics',
      },
    );

    await _sendAction(
      client,
      baseUrl: baseUrl,
      apiKey: apiKey,
      label: '2/3 High-Value Refund ₹25,000 (APPROVE/DENY LIVE IN APP!)',
      agent: 'billing-bot',
      tool: 'stripe.refund',
      payload: {
        'order_id': 'ORD-98421',
        'customer': 'rahul.sharma@customer.in',
        'amount': 25000,
        'currency': 'INR',
      },
    );

    await _sendAction(
      client,
      baseUrl: baseUrl,
      apiKey: apiKey,
      label: '3/3 Destructive SQL DROP TABLE orders (auto-block)',
      agent: 'rogue-sql-bot',
      tool: 'sql.execute',
      payload: {
        'query': 'DROP TABLE orders;',
        'database': 'production',
      },
    );
  } finally {
    client.close(force: true);
  }
}

Future<void> _sendAction(
  HttpClient client, {
  required String baseUrl,
  required String apiKey,
  required String label,
  required String agent,
  required String tool,
  required Map<String, dynamic> payload,
}) async {
  final uri = Uri.parse('${baseUrl.replaceAll(RegExp(r'/+$'), '')}/gate/v1/actions');
  stdout.writeln('\x1B[1m\x1B[96m▶ $label\x1B[0m');
  stdout.writeln('  Tool   : $tool');
  stdout.writeln('  Payload: ${jsonEncode(payload)}');
  stdout.writeln('  Waiting for Gatekeep decision...');

  final sw = Stopwatch()..start();
  final req = await client.postUrl(uri);
  req.headers.contentType = ContentType.json;
  req.headers.set('X-Agent-Key', apiKey);
  req.write(jsonEncode({'agent': agent, 'tool': tool, 'payload': payload}));

  final resp = await req.close();
  final text = await resp.transform(utf8.decoder).join();
  sw.stop();

  final (color, badge) = switch (resp.statusCode) {
    200 => ('\x1B[92m', 'ALLOWED'),
    403 => ('\x1B[91m', 'BLOCKED'),
    408 => ('\x1B[93m', 'EXPIRED'),
    _ => ('\x1B[93m', 'HTTP ${resp.statusCode}'),
  };

  stdout.writeln(
    '  $color\x1B[1m◀ [$badge] HTTP ${resp.statusCode} (${(sw.elapsedMilliseconds / 1000).toStringAsFixed(1)}s)\x1B[0m',
  );
  stdout.writeln('  Response: $text\n');
}
