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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'policy_decision.dart' as _i43d2x1v;

/// Security rule evaluated deterministically by the Gatekeep policy engine.
abstract class Policy
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Policy._({
    this.id,
    required this.name,
    String? description,
    required this.toolPattern,
    String? matchKeywords,
    this.amountThreshold,
    required this.decision,
    int? riskLevel,
    int? timeoutSeconds,
    int? priority,
    bool? isEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : description = description ?? '',
       matchKeywords = matchKeywords ?? '',
       riskLevel = riskLevel ?? 50,
       timeoutSeconds = timeoutSeconds ?? 45,
       priority = priority ?? 100,
       isEnabled = isEnabled ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Policy({
    int? id,
    required String name,
    String? description,
    required String toolPattern,
    String? matchKeywords,
    double? amountThreshold,
    required _i43d2x1v.PolicyDecision decision,
    int? riskLevel,
    int? timeoutSeconds,
    int? priority,
    bool? isEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _PolicyImpl;

  factory Policy.fromJson(Map<String, dynamic> jsonSerialization) {
    return Policy(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      toolPattern: jsonSerialization['toolPattern'] as String,
      matchKeywords: jsonSerialization['matchKeywords'] as String?,
      amountThreshold: (jsonSerialization['amountThreshold'] as num?)
          ?.toDouble(),
      decision: _i43d2x1v.PolicyDecision.fromJson(
        (jsonSerialization['decision'] as String),
      ),
      riskLevel: jsonSerialization['riskLevel'] as int?,
      timeoutSeconds: jsonSerialization['timeoutSeconds'] as int?,
      priority: jsonSerialization['priority'] as int?,
      isEnabled: jsonSerialization['isEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isEnabled']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String description;

  String toolPattern;

  String matchKeywords;

  double? amountThreshold;

  _i43d2x1v.PolicyDecision decision;

  int riskLevel;

  int timeoutSeconds;

  int priority;

  bool isEnabled;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Policy]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Policy copyWith({
    int? id,
    String? name,
    String? description,
    String? toolPattern,
    String? matchKeywords,
    double? amountThreshold,
    _i43d2x1v.PolicyDecision? decision,
    int? riskLevel,
    int? timeoutSeconds,
    int? priority,
    bool? isEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Policy',
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      'toolPattern': toolPattern,
      'matchKeywords': matchKeywords,
      if (amountThreshold != null) 'amountThreshold': amountThreshold,
      'decision': decision.toJson(),
      'riskLevel': riskLevel,
      'timeoutSeconds': timeoutSeconds,
      'priority': priority,
      'isEnabled': isEnabled,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Policy',
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      'toolPattern': toolPattern,
      'matchKeywords': matchKeywords,
      if (amountThreshold != null) 'amountThreshold': amountThreshold,
      'decision': decision.toJson(),
      'riskLevel': riskLevel,
      'timeoutSeconds': timeoutSeconds,
      'priority': priority,
      'isEnabled': isEnabled,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PolicyImpl extends Policy {
  _PolicyImpl({
    int? id,
    required String name,
    String? description,
    required String toolPattern,
    String? matchKeywords,
    double? amountThreshold,
    required _i43d2x1v.PolicyDecision decision,
    int? riskLevel,
    int? timeoutSeconds,
    int? priority,
    bool? isEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         name: name,
         description: description,
         toolPattern: toolPattern,
         matchKeywords: matchKeywords,
         amountThreshold: amountThreshold,
         decision: decision,
         riskLevel: riskLevel,
         timeoutSeconds: timeoutSeconds,
         priority: priority,
         isEnabled: isEnabled,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Policy]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Policy copyWith({
    Object? id = _Undefined,
    String? name,
    String? description,
    String? toolPattern,
    String? matchKeywords,
    Object? amountThreshold = _Undefined,
    _i43d2x1v.PolicyDecision? decision,
    int? riskLevel,
    int? timeoutSeconds,
    int? priority,
    bool? isEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Policy(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      toolPattern: toolPattern ?? this.toolPattern,
      matchKeywords: matchKeywords ?? this.matchKeywords,
      amountThreshold: amountThreshold is double?
          ? amountThreshold
          : this.amountThreshold,
      decision: decision ?? this.decision,
      riskLevel: riskLevel ?? this.riskLevel,
      timeoutSeconds: timeoutSeconds ?? this.timeoutSeconds,
      priority: priority ?? this.priority,
      isEnabled: isEnabled ?? this.isEnabled,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
