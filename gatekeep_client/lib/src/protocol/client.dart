/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:gatekeep_client/src/protocol/action_event.dart' as _i4wuiqy1;
import 'package:gatekeep_client/src/protocol/action_request.dart' as _ikyg7n5o;
import 'package:gatekeep_client/src/protocol/action_status.dart' as _it4z1rre;
import 'package:gatekeep_client/src/protocol/agent_key.dart' as _if7qb7s1;
import 'package:gatekeep_client/src/protocol/audit_entry.dart' as _i661lvft;
import 'package:gatekeep_client/src/protocol/audit_verification_result.dart'
    as _i09oavsu;
import 'package:gatekeep_client/src/protocol/created_agent_key.dart'
    as _i227to85;
import 'package:gatekeep_client/src/protocol/dashboard_stats.dart' as _itb1w47f;
import 'package:gatekeep_client/src/protocol/greetings/greeting.dart'
    as _iwpvp154;
import 'package:gatekeep_client/src/protocol/policy.dart' as _ic3iectq;
import 'package:gatekeep_client/src/protocol/simulation_result.dart'
    as _ij113yv0;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Password-based email identity provider endpoint so operators and judges can
/// sign in immediately with email & password (no SMTP required).
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Authenticated RPC + WebSocket streaming endpoint powering the Gatekeep
/// Flutter command center.
/// {@category Endpoint}
class EndpointApproval extends _isc.EndpointRef {
  EndpointApproval(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'approval';

  /// Streams live [ActionEvent] updates (new pending cards, approvals, denials,
  /// auto-blocks, expiries) over Serverpod WebSockets.
  _ida.Stream<_i4wuiqy1.ActionEvent> watchRequests() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i4wuiqy1.ActionEvent>,
        _i4wuiqy1.ActionEvent
      >(
        'approval',
        'watchRequests',
        {},
        {},
      );

  /// Lists all currently pending approval requests (newest first).
  _ida.Future<List<_ikyg7n5o.ActionRequest>> listPending() =>
      caller.callServerEndpoint<List<_ikyg7n5o.ActionRequest>>(
        'approval',
        'listPending',
        {},
      );

  /// Lists recent action requests with optional status/agent filters.
  _ida.Future<List<_ikyg7n5o.ActionRequest>> listRequests({
    _it4z1rre.ActionStatus? status,
    String? agentName,
    required int limit,
  }) => caller.callServerEndpoint<List<_ikyg7n5o.ActionRequest>>(
    'approval',
    'listRequests',
    {
      'status': status,
      'agentName': agentName,
      'limit': limit,
    },
  );

  /// Returns dashboard KPI counters.
  _ida.Future<_itb1w47f.DashboardStats> getStats() =>
      caller.callServerEndpoint<_itb1w47f.DashboardStats>(
        'approval',
        'getStats',
        {},
      );

  /// Approves or denies a pending action request, notifies waiting agents,
  /// cancels the FutureCall timer, and appends a hash-chained audit record.
  _ida.Future<_ikyg7n5o.ActionRequest> decide(
    int requestId,
    bool approve,
    String? reason,
  ) => caller.callServerEndpoint<_ikyg7n5o.ActionRequest>(
    'approval',
    'decide',
    {
      'requestId': requestId,
      'approve': approve,
      'reason': reason,
    },
  );

  /// Lists append-only hash-chained audit entries (newest first).
  /// Never exposes update or delete methods.
  _ida.Future<List<_i661lvft.AuditEntry>> listAudit({
    int? requestId,
    required int limit,
  }) => caller.callServerEndpoint<List<_i661lvft.AuditEntry>>(
    'approval',
    'listAudit',
    {
      'requestId': requestId,
      'limit': limit,
    },
  );

  /// Cryptographically verifies the SHA-256 hash chain across all audit rows.
  _ida.Future<_i09oavsu.AuditVerificationResult> verifyAuditChain() =>
      caller.callServerEndpoint<_i09oavsu.AuditVerificationResult>(
        'approval',
        'verifyAuditChain',
        {},
      );

  /// Lists all policies ordered by evaluation priority.
  _ida.Future<List<_ic3iectq.Policy>> listPolicies() =>
      caller.callServerEndpoint<List<_ic3iectq.Policy>>(
        'approval',
        'listPolicies',
        {},
      );

  /// Creates a new policy or updates an existing policy.
  _ida.Future<_ic3iectq.Policy> savePolicy(_ic3iectq.Policy policy) =>
      caller.callServerEndpoint<_ic3iectq.Policy>(
        'approval',
        'savePolicy',
        {'policy': policy},
      );

  /// Deletes a policy rule.
  _ida.Future<void> deletePolicy(int policyId) =>
      caller.callServerEndpoint<void>(
        'approval',
        'deletePolicy',
        {'policyId': policyId},
      );

  /// Lists registered agent API keys (`keyHash` is `scope=serverOnly`).
  _ida.Future<List<_if7qb7s1.AgentKey>> listAgentKeys() =>
      caller.callServerEndpoint<List<_if7qb7s1.AgentKey>>(
        'approval',
        'listAgentKeys',
        {},
      );

  /// Creates a new hashed agent API key and returns the raw key ONCE.
  _ida.Future<_i227to85.CreatedAgentKey> createAgentKey(String agentName) =>
      caller.callServerEndpoint<_i227to85.CreatedAgentKey>(
        'approval',
        'createAgentKey',
        {'agentName': agentName},
      );

  /// Revokes (disables) or re-activates an agent API key.
  _ida.Future<_if7qb7s1.AgentKey> setAgentKeyActive(
    int keyId,
    bool isActive,
  ) => caller.callServerEndpoint<_if7qb7s1.AgentKey>(
    'approval',
    'setAgentKeyActive',
    {
      'keyId': keyId,
      'isActive': isActive,
    },
  );

  /// Returns the demo agent name for display hints in the Simulator / Keys UI.
  _ida.Future<String> getDemoAgentName() => caller.callServerEndpoint<String>(
    'approval',
    'getDemoAgentName',
    {},
  );

  /// Triggers a simulated AI agent action through the exact same real pipeline
  /// (`PolicyEngine` -> `AuditService` -> `FutureCall` -> `Stream`).
  ///
  /// Presets: `safe_read`, `risky_refund`, `delete_users`, `drop_orders`,
  /// `external_email`, `prod_deploy`, or `custom`.
  _ida.Future<_ij113yv0.SimulationResult> simulateAction({
    required String preset,
    String? customAgent,
    String? customTool,
    String? customPayloadJson,
  }) => caller.callServerEndpoint<_ij113yv0.SimulationResult>(
    'approval',
    'simulateAction',
    {
      'preset': preset,
      'customAgent': customAgent,
      'customTool': customTool,
      'customPayloadJson': customPayloadJson,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_iwpvp154.Greeting> hello(String name) =>
      caller.callServerEndpoint<_iwpvp154.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointApproval approval = EndpointApproval(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'approval': approval,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
