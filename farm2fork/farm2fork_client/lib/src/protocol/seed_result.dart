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

/// Result of seeding initial demo data.
abstract class SeedResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SeedResult._({
    required this.seeded,
    required this.message,
    required this.adminEmail,
    this.deviceId,
    this.apiKey,
    required this.readingsCreated,
  });

  factory SeedResult({
    required bool seeded,
    required String message,
    required String adminEmail,
    String? deviceId,
    String? apiKey,
    required int readingsCreated,
  }) = _SeedResultImpl;

  factory SeedResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeedResult(
      seeded: _isc.BoolJsonExtension.fromJson(jsonSerialization['seeded']),
      message: jsonSerialization['message'] as String,
      adminEmail: jsonSerialization['adminEmail'] as String,
      deviceId: jsonSerialization['deviceId'] as String?,
      apiKey: jsonSerialization['apiKey'] as String?,
      readingsCreated: jsonSerialization['readingsCreated'] as int,
    );
  }

  bool seeded;

  String message;

  String adminEmail;

  String? deviceId;

  String? apiKey;

  int readingsCreated;

  /// Returns a shallow copy of this [SeedResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SeedResult copyWith({
    bool? seeded,
    String? message,
    String? adminEmail,
    String? deviceId,
    String? apiKey,
    int? readingsCreated,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeedResult',
      'seeded': seeded,
      'message': message,
      'adminEmail': adminEmail,
      if (deviceId != null) 'deviceId': deviceId,
      if (apiKey != null) 'apiKey': apiKey,
      'readingsCreated': readingsCreated,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SeedResult',
      'seeded': seeded,
      'message': message,
      'adminEmail': adminEmail,
      if (deviceId != null) 'deviceId': deviceId,
      if (apiKey != null) 'apiKey': apiKey,
      'readingsCreated': readingsCreated,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SeedResultImpl extends SeedResult {
  _SeedResultImpl({
    required bool seeded,
    required String message,
    required String adminEmail,
    String? deviceId,
    String? apiKey,
    required int readingsCreated,
  }) : super._(
         seeded: seeded,
         message: message,
         adminEmail: adminEmail,
         deviceId: deviceId,
         apiKey: apiKey,
         readingsCreated: readingsCreated,
       );

  /// Returns a shallow copy of this [SeedResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SeedResult copyWith({
    bool? seeded,
    String? message,
    String? adminEmail,
    Object? deviceId = _Undefined,
    Object? apiKey = _Undefined,
    int? readingsCreated,
  }) {
    return SeedResult(
      seeded: seeded ?? this.seeded,
      message: message ?? this.message,
      adminEmail: adminEmail ?? this.adminEmail,
      deviceId: deviceId is String? ? deviceId : this.deviceId,
      apiKey: apiKey is String? ? apiKey : this.apiKey,
      readingsCreated: readingsCreated ?? this.readingsCreated,
    );
  }
}
