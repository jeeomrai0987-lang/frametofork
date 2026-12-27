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

/// Integrity verification summary for the SHA-256 hash-chain ledger.
abstract class LedgerVerification
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LedgerVerification._({
    required this.valid,
    required this.checked,
    required this.total,
    this.brokenAt,
    this.latestHash,
  });

  factory LedgerVerification({
    required bool valid,
    required int checked,
    required int total,
    int? brokenAt,
    String? latestHash,
  }) = _LedgerVerificationImpl;

  factory LedgerVerification.fromJson(Map<String, dynamic> jsonSerialization) {
    return LedgerVerification(
      valid: _isc.BoolJsonExtension.fromJson(jsonSerialization['valid']),
      checked: jsonSerialization['checked'] as int,
      total: jsonSerialization['total'] as int,
      brokenAt: jsonSerialization['brokenAt'] as int?,
      latestHash: jsonSerialization['latestHash'] as String?,
    );
  }

  bool valid;

  int checked;

  int total;

  int? brokenAt;

  String? latestHash;

  /// Returns a shallow copy of this [LedgerVerification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LedgerVerification copyWith({
    bool? valid,
    int? checked,
    int? total,
    int? brokenAt,
    String? latestHash,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LedgerVerification',
      'valid': valid,
      'checked': checked,
      'total': total,
      if (brokenAt != null) 'brokenAt': brokenAt,
      if (latestHash != null) 'latestHash': latestHash,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LedgerVerification',
      'valid': valid,
      'checked': checked,
      'total': total,
      if (brokenAt != null) 'brokenAt': brokenAt,
      if (latestHash != null) 'latestHash': latestHash,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LedgerVerificationImpl extends LedgerVerification {
  _LedgerVerificationImpl({
    required bool valid,
    required int checked,
    required int total,
    int? brokenAt,
    String? latestHash,
  }) : super._(
         valid: valid,
         checked: checked,
         total: total,
         brokenAt: brokenAt,
         latestHash: latestHash,
       );

  /// Returns a shallow copy of this [LedgerVerification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LedgerVerification copyWith({
    bool? valid,
    int? checked,
    int? total,
    Object? brokenAt = _Undefined,
    Object? latestHash = _Undefined,
  }) {
    return LedgerVerification(
      valid: valid ?? this.valid,
      checked: checked ?? this.checked,
      total: total ?? this.total,
      brokenAt: brokenAt is int? ? brokenAt : this.brokenAt,
      latestHash: latestHash is String? ? latestHash : this.latestHash,
    );
  }
}
