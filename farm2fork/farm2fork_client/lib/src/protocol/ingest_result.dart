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

/// Response returned when a reading is ingested and anchored to the ledger.
abstract class IngestResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IngestResult._({
    required this.message,
    required this.readingId,
    required this.ledgerHash,
  });

  factory IngestResult({
    required String message,
    required int readingId,
    required String ledgerHash,
  }) = _IngestResultImpl;

  factory IngestResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return IngestResult(
      message: jsonSerialization['message'] as String,
      readingId: jsonSerialization['readingId'] as int,
      ledgerHash: jsonSerialization['ledgerHash'] as String,
    );
  }

  String message;

  int readingId;

  String ledgerHash;

  /// Returns a shallow copy of this [IngestResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IngestResult copyWith({
    String? message,
    int? readingId,
    String? ledgerHash,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IngestResult',
      'message': message,
      'readingId': readingId,
      'ledgerHash': ledgerHash,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IngestResult',
      'message': message,
      'readingId': readingId,
      'ledgerHash': ledgerHash,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _IngestResultImpl extends IngestResult {
  _IngestResultImpl({
    required String message,
    required int readingId,
    required String ledgerHash,
  }) : super._(
         message: message,
         readingId: readingId,
         ledgerHash: ledgerHash,
       );

  /// Returns a shallow copy of this [IngestResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IngestResult copyWith({
    String? message,
    int? readingId,
    String? ledgerHash,
  }) {
    return IngestResult(
      message: message ?? this.message,
      readingId: readingId ?? this.readingId,
      ledgerHash: ledgerHash ?? this.ledgerHash,
    );
  }
}
