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

/// Registered IoT sensor node.
abstract class Device
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Device._({
    this.id,
    required this.deviceId,
    required this.name,
    required this.location,
    required this.status,
    this.lastSeen,
    required this.battery,
    required this.createdAt,
  });

  factory Device({
    int? id,
    required String deviceId,
    required String name,
    required String location,
    required String status,
    DateTime? lastSeen,
    required int battery,
    required DateTime createdAt,
  }) = _DeviceImpl;

  factory Device.fromJson(Map<String, dynamic> jsonSerialization) {
    return Device(
      id: jsonSerialization['id'] as int?,
      deviceId: jsonSerialization['deviceId'] as String,
      name: jsonSerialization['name'] as String,
      location: jsonSerialization['location'] as String,
      status: jsonSerialization['status'] as String,
      lastSeen: jsonSerialization['lastSeen'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeen']),
      battery: jsonSerialization['battery'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String deviceId;

  String name;

  String location;

  String status;

  DateTime? lastSeen;

  int battery;

  DateTime createdAt;

  /// Returns a shallow copy of this [Device]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Device copyWith({
    int? id,
    String? deviceId,
    String? name,
    String? location,
    String? status,
    DateTime? lastSeen = const _isc.$UndefinedDateTime(),
    int? battery,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Device',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      'name': name,
      'location': location,
      'status': status,
      if (lastSeen != null) 'lastSeen': lastSeen?.toJson(),
      'battery': battery,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Device',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      'name': name,
      'location': location,
      'status': status,
      if (lastSeen != null) 'lastSeen': lastSeen?.toJson(),
      'battery': battery,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DeviceImpl extends Device {
  _DeviceImpl({
    int? id,
    required String deviceId,
    required String name,
    required String location,
    required String status,
    DateTime? lastSeen,
    required int battery,
    required DateTime createdAt,
  }) : super._(
         id: id,
         deviceId: deviceId,
         name: name,
         location: location,
         status: status,
         lastSeen: lastSeen,
         battery: battery,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Device]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Device copyWith({
    Object? id = _Undefined,
    String? deviceId,
    String? name,
    String? location,
    String? status,
    DateTime? lastSeen = const _isc.$UndefinedDateTime(),
    int? battery,
    DateTime? createdAt,
  }) {
    return Device(
      id: id is int? ? id : this.id,
      deviceId: deviceId ?? this.deviceId,
      name: name ?? this.name,
      location: location ?? this.location,
      status: status ?? this.status,
      lastSeen: lastSeen is _isc.UndefinedSentinel ? this.lastSeen : lastSeen,
      battery: battery ?? this.battery,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
