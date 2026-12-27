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

/// Environmental sensor reading recorded by an IoT node.
abstract class Reading
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Reading._({
    this.id,
    required this.deviceId,
    required this.temperature,
    required this.humidity,
    required this.ethylene,
    this.latitude,
    this.longitude,
    required this.recordedAt,
    required this.receivedAt,
    required this.alert,
    this.ledgerHash,
  });

  factory Reading({
    int? id,
    required String deviceId,
    required double temperature,
    required double humidity,
    required double ethylene,
    double? latitude,
    double? longitude,
    required DateTime recordedAt,
    required DateTime receivedAt,
    required bool alert,
    String? ledgerHash,
  }) = _ReadingImpl;

  factory Reading.fromJson(Map<String, dynamic> jsonSerialization) {
    return Reading(
      id: jsonSerialization['id'] as int?,
      deviceId: jsonSerialization['deviceId'] as String,
      temperature: (jsonSerialization['temperature'] as num).toDouble(),
      humidity: (jsonSerialization['humidity'] as num).toDouble(),
      ethylene: (jsonSerialization['ethylene'] as num).toDouble(),
      latitude: (jsonSerialization['latitude'] as num?)?.toDouble(),
      longitude: (jsonSerialization['longitude'] as num?)?.toDouble(),
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
      receivedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
      alert: _isc.BoolJsonExtension.fromJson(jsonSerialization['alert']),
      ledgerHash: jsonSerialization['ledgerHash'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String deviceId;

  double temperature;

  double humidity;

  double ethylene;

  double? latitude;

  double? longitude;

  DateTime recordedAt;

  DateTime receivedAt;

  bool alert;

  String? ledgerHash;

  /// Returns a shallow copy of this [Reading]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Reading copyWith({
    int? id,
    String? deviceId,
    double? temperature,
    double? humidity,
    double? ethylene,
    double? latitude,
    double? longitude,
    DateTime? recordedAt,
    DateTime? receivedAt,
    bool? alert,
    String? ledgerHash,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Reading',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      'temperature': temperature,
      'humidity': humidity,
      'ethylene': ethylene,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'recordedAt': recordedAt.toJson(),
      'receivedAt': receivedAt.toJson(),
      'alert': alert,
      if (ledgerHash != null) 'ledgerHash': ledgerHash,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Reading',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      'temperature': temperature,
      'humidity': humidity,
      'ethylene': ethylene,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'recordedAt': recordedAt.toJson(),
      'receivedAt': receivedAt.toJson(),
      'alert': alert,
      if (ledgerHash != null) 'ledgerHash': ledgerHash,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReadingImpl extends Reading {
  _ReadingImpl({
    int? id,
    required String deviceId,
    required double temperature,
    required double humidity,
    required double ethylene,
    double? latitude,
    double? longitude,
    required DateTime recordedAt,
    required DateTime receivedAt,
    required bool alert,
    String? ledgerHash,
  }) : super._(
         id: id,
         deviceId: deviceId,
         temperature: temperature,
         humidity: humidity,
         ethylene: ethylene,
         latitude: latitude,
         longitude: longitude,
         recordedAt: recordedAt,
         receivedAt: receivedAt,
         alert: alert,
         ledgerHash: ledgerHash,
       );

  /// Returns a shallow copy of this [Reading]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Reading copyWith({
    Object? id = _Undefined,
    String? deviceId,
    double? temperature,
    double? humidity,
    double? ethylene,
    Object? latitude = _Undefined,
    Object? longitude = _Undefined,
    DateTime? recordedAt,
    DateTime? receivedAt,
    bool? alert,
    Object? ledgerHash = _Undefined,
  }) {
    return Reading(
      id: id is int? ? id : this.id,
      deviceId: deviceId ?? this.deviceId,
      temperature: temperature ?? this.temperature,
      humidity: humidity ?? this.humidity,
      ethylene: ethylene ?? this.ethylene,
      latitude: latitude is double? ? latitude : this.latitude,
      longitude: longitude is double? ? longitude : this.longitude,
      recordedAt: recordedAt ?? this.recordedAt,
      receivedAt: receivedAt ?? this.receivedAt,
      alert: alert ?? this.alert,
      ledgerHash: ledgerHash is String? ? ledgerHash : this.ledgerHash,
    );
  }
}
