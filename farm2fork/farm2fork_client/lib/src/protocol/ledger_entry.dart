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

/// Append-only SHA-256 hash-chained ledger entry.
abstract class LedgerEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LedgerEntry._({
    this.id,
    required this.sequence,
    required this.recordId,
    required this.deviceId,
    required this.recordedAt,
    required this.payloadHash,
    required this.previousHash,
    required this.hash,
    required this.algorithm,
    required this.createdAt,
  });

  factory LedgerEntry({
    int? id,
    required int sequence,
    required int recordId,
    required String deviceId,
    required DateTime recordedAt,
    required String payloadHash,
    required String previousHash,
    required String hash,
    required String algorithm,
    required DateTime createdAt,
  }) = _LedgerEntryImpl;

  factory LedgerEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return LedgerEntry(
      id: jsonSerialization['id'] as int?,
      sequence: jsonSerialization['sequence'] as int,
      recordId: jsonSerialization['recordId'] as int,
      deviceId: jsonSerialization['deviceId'] as String,
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
      payloadHash: jsonSerialization['payloadHash'] as String,
      previousHash: jsonSerialization['previousHash'] as String,
      hash: jsonSerialization['hash'] as String,
      algorithm: jsonSerialization['algorithm'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int sequence;

  int recordId;

  String deviceId;

  DateTime recordedAt;

  String payloadHash;

  String previousHash;

  String hash;

  String algorithm;

  DateTime createdAt;

  /// Returns a shallow copy of this [LedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LedgerEntry copyWith({
    int? id,
    int? sequence,
    int? recordId,
    String? deviceId,
    DateTime? recordedAt,
    String? payloadHash,
    String? previousHash,
    String? hash,
    String? algorithm,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LedgerEntry',
      if (id != null) 'id': id,
      'sequence': sequence,
      'recordId': recordId,
      'deviceId': deviceId,
      'recordedAt': recordedAt.toJson(),
      'payloadHash': payloadHash,
      'previousHash': previousHash,
      'hash': hash,
      'algorithm': algorithm,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LedgerEntry',
      if (id != null) 'id': id,
      'sequence': sequence,
      'recordId': recordId,
      'deviceId': deviceId,
      'recordedAt': recordedAt.toJson(),
      'payloadHash': payloadHash,
      'previousHash': previousHash,
      'hash': hash,
      'algorithm': algorithm,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LedgerEntryImpl extends LedgerEntry {
  _LedgerEntryImpl({
    int? id,
    required int sequence,
    required int recordId,
    required String deviceId,
    required DateTime recordedAt,
    required String payloadHash,
    required String previousHash,
    required String hash,
    required String algorithm,
    required DateTime createdAt,
  }) : super._(
         id: id,
         sequence: sequence,
         recordId: recordId,
         deviceId: deviceId,
         recordedAt: recordedAt,
         payloadHash: payloadHash,
         previousHash: previousHash,
         hash: hash,
         algorithm: algorithm,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [LedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LedgerEntry copyWith({
    Object? id = _Undefined,
    int? sequence,
    int? recordId,
    String? deviceId,
    DateTime? recordedAt,
    String? payloadHash,
    String? previousHash,
    String? hash,
    String? algorithm,
    DateTime? createdAt,
  }) {
    return LedgerEntry(
      id: id is int? ? id : this.id,
      sequence: sequence ?? this.sequence,
      recordId: recordId ?? this.recordId,
      deviceId: deviceId ?? this.deviceId,
      recordedAt: recordedAt ?? this.recordedAt,
      payloadHash: payloadHash ?? this.payloadHash,
      previousHash: previousHash ?? this.previousHash,
      hash: hash ?? this.hash,
      algorithm: algorithm ?? this.algorithm,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
