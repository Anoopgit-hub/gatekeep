import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:gatekeep_client/gatekeep_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

/// Global Serverpod client used across the Gatekeep app.
late Client client;

/// Currently active backend server URL.
String currentServerUrl = 'http://localhost:8080/';

/// Initializes the Serverpod client using `--dart-define=SERVER_URL=...`,
/// `assets/config.json` (automatically served by Serverpod Cloud), or
/// `http://localhost:8080/` during local development.
Future<void> initializeClient({String? overrideUrl}) async {
  final resolvedUrl = overrideUrl?.trim().isNotEmpty == true
      ? _normalizeUrl(overrideUrl!)
      : _normalizeUrl(await getServerUrl());

  currentServerUrl = resolvedUrl;
  client = Client(resolvedUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  unawaited(client.auth.initialize());
}

/// Switches the active backend URL at runtime (e.g. local <-> Serverpod Cloud).
Future<void> switchServerUrl(String url) async {
  await initializeClient(overrideUrl: url);
}

/// Best-effort base URL for the HTTP agent gateway (`/gate/v1/...`),
/// derived from the active API server URL.
String deriveGatewayBaseUrl() {
  final uri = Uri.tryParse(currentServerUrl);
  if (uri == null) return 'http://localhost:8082';
  // Local dev convention: API server runs on 8080, web server/gateway on 8082.
  if (uri.port == 8080 &&
      (uri.host == 'localhost' || uri.host == '127.0.0.1')) {
    return uri.replace(port: 8082).toString().replaceAll(RegExp(r'/$'), '');
  }
  if (kIsWeb && !uri.host.startsWith('api.')) {
    return Uri.base.origin;
  }
  return currentServerUrl.replaceAll(RegExp(r'/$'), '');
}

String _normalizeUrl(String url) {
  final trimmed = url.trim();
  return trimmed.endsWith('/') ? trimmed : '$trimmed/';
}
