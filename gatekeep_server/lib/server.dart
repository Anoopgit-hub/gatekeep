import 'dart:io';

import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/cache_busting.dart';
import 'src/generated/serverpod.dart';
import 'src/services/seed_service.dart';
import 'src/web/routes/app_config_route.dart';
import 'src/web/routes/gate_routes.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod. The generated Serverpod class is already connected
  // with your project's generated code.
  final pod = Serverpod(args);

  // Initialize authentication services for the server.
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      ServerpodCloudEmailIdpConfig(
        appDisplayName: 'Gatekeep',
      ),
    ],
  );

  // CORS middleware for the agent-facing HTTP gateway.
  pod.webServer.addMiddleware(gateCorsMiddleware, '/gate/v1');

  // Agent-facing HTTP gateway routes (JSON-over-HTTP with X-Agent-Key header).
  pod.webServer.addRoute(GateHealthRoute(), '/gate/v1/health');
  pod.webServer.addRoute(GateActionRoute(), '/gate/v1/actions');
  pod.webServer.addRoute(GateActionStatusRoute(), '/gate/v1/actions/:id');

  // Serve all files in the web/static relative directory under /web.
  pod.webServer.addRoute(
    StaticRoute.withCacheBusting(cacheBustingConfig),
    cacheBustingConfig.mountPrefix,
  );

  // Setup the app config route served to the Flutter web app.
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/assets/assets/config.json',
  );

  // Serve the built Flutter web app under / when web/app exists.
  final appDir = Directory(Uri(path: 'web/app').toFilePath());
  if (appDir.existsSync()) {
    pod.webServer.addRoute(
      FlutterRoute(
        appDir,
        enableWasmHeaders: false,
      ),
      '/',
    );
  } else {
    final defaultRoute = StaticRoute.file(
      File(
        Uri(path: 'web/pages/build_flutter_app.html').toFilePath(),
      ),
    );

    pod.webServer.addMiddleware(
      FallbackMiddleware(
        fallback: defaultRoute,
        on: (response) => response.statusCode == 404,
      ).call,
      '/',
    );

    pod.webServer.addRoute(
      defaultRoute,
      '/**',
    );
  }

  // Configure cloud storage (falls back cleanly to DB locally).
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  // Start the server.
  await pod.start();

  // Seed default policies, demo agent key, genesis audit entry, and judge admin account.
  await SeedService.seedAll(pod);
}
