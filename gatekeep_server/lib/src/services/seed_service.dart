import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import 'agent_key_service.dart';
import 'audit_service.dart';
import 'policy_engine.dart';

/// Idempotent startup seeding so a fresh local or Serverpod Cloud deployment
/// is immediately demo-ready for judges.
class SeedService {
  /// Default hackathon demo agent key (only seeded when zero keys exist).
  /// Users can revoke it and rotate to new keys in the Policies & Keys screen.
  static const String demoAgentRawKey = 'gk_demo_rogue_agent_2026';
  static const String demoAgentName = 'billing-bot';

  /// Default admin credentials for judges (also documented in README).
  static const String defaultAdminEmail = 'admin@gatekeep.dev';
  static const String defaultAdminPassword = 'Gatekeep@2026';

  static Future<void> seedAll(Serverpod pod) async {
    final session = await pod.createSession();
    try {
      await _seedPolicies(session);
      await _seedDemoAgentKey(session);
      await _seedGenesisAuditEntry(session);
      await _seedAdminAccount(session);
    } catch (e, st) {
      session.log(
        'SeedService warning: failed to seed initial data.',
        level: LogLevel.warning,
        exception: e,
        stackTrace: st,
      );
    } finally {
      await session.close();
    }
  }

  static Future<void> _seedPolicies(Session session) async {
    final count = await Policy.db.count(session);
    if (count > 0) return;

    final defaults = PolicyEngine.buildDefaultPolicies();
    await Policy.db.insert(session, defaults);
    session.log('Seeded ${defaults.length} default Gatekeep policies.');
  }

  static Future<void> _seedDemoAgentKey(Session session) async {
    final count = await AgentKey.db.count(session);
    if (count > 0) return;

    await AgentKeyService.createKey(
      session,
      agentName: demoAgentName,
      fixedRawKey: demoAgentRawKey,
    );
    session.log(
      'Seeded demo agent key for "$demoAgentName" (prefix: ${AgentKeyService.prefixOf(demoAgentRawKey)}).',
    );
  }

  static Future<void> _seedGenesisAuditEntry(Session session) async {
    final count = await AuditEntry.db.count(session);
    if (count > 0) return;

    await AuditService.log(
      session,
      requestId: 0,
      eventType: 'system_initialized',
      actor: 'system:gatekeep',
      detail: {
        'message': 'Gatekeep tamper-evident SHA-256 audit chain initialized.',
        'policiesSeeded': await Policy.db.count(session),
      },
    );
  }

  static Future<void> _seedAdminAccount(Session session) async {
    final emailIdp = AuthServices.instance.emailIdp;
    final existing = await emailIdp.admin.findAccount(
      session,
      email: defaultAdminEmail,
    );
    if (existing != null) return;

    final authUser = await AuthServices.instance.authUsers.create(
      session,
      scopes: {Scope.admin},
    );
    await AuthServices.instance.userProfiles.createUserProfile(
      session,
      authUser.id,
      UserProfileData(
        userName: 'gatekeep-admin',
        fullName: 'Gatekeep Operator',
        email: defaultAdminEmail,
      ),
    );
    await emailIdp.admin.createEmailAuthentication(
      session,
      authUserId: authUser.id,
      email: defaultAdminEmail,
      password: defaultAdminPassword,
    );
    session.log('Seeded default admin account ($defaultAdminEmail).');
  }
}
