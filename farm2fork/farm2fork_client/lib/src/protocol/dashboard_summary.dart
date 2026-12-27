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
import 'package:farm2fork_client/src/protocol/protocol.dart' as _irukhhs1;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'device.dart' as _ilo09f9g;
import 'reading.dart' as _i80zs86k;

/// Aggregated metrics and latest snapshot for the dashboard.
abstract class DashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummary._({
    required this.totalDevices,
    required this.onlineDevices,
    required this.totalReadings,
    required this.alerts,
    required this.ledgerCount,
    this.latest,
    required this.devices,
  });

  factory DashboardSummary({
    required int totalDevices,
    required int onlineDevices,
    required int totalReadings,
    required int alerts,
    required int ledgerCount,
    _i80zs86k.Reading? latest,
    required List<_ilo09f9g.Device> devices,
  }) = _DashboardSummaryImpl;

  factory DashboardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummary(
      totalDevices: jsonSerialization['totalDevices'] as int,
      onlineDevices: jsonSerialization['onlineDevices'] as int,
      totalReadings: jsonSerialization['totalReadings'] as int,
      alerts: jsonSerialization['alerts'] as int,
      ledgerCount: jsonSerialization['ledgerCount'] as int,
      latest: jsonSerialization['latest'] == null
          ? null
          : _irukhhs1.Protocol().deserialize<_i80zs86k.Reading>(
              jsonSerialization['latest'],
            ),
      devices: _irukhhs1.Protocol().deserialize<List<_ilo09f9g.Device>>(
        jsonSerialization['devices'],
      ),
    );
  }

  int totalDevices;

  int onlineDevices;

  int totalReadings;

  int alerts;

  int ledgerCount;

  _i80zs86k.Reading? latest;

  List<_ilo09f9g.Device> devices;

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummary copyWith({
    int? totalDevices,
    int? onlineDevices,
    int? totalReadings,
    int? alerts,
    int? ledgerCount,
    _i80zs86k.Reading? latest = const _UndefinedDashboardSummary$latest(),
    List<_ilo09f9g.Device>? devices,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummary',
      'totalDevices': totalDevices,
      'onlineDevices': onlineDevices,
      'totalReadings': totalReadings,
      'alerts': alerts,
      'ledgerCount': ledgerCount,
      if (latest != null) 'latest': latest?.toJson(),
      'devices': devices.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummary',
      'totalDevices': totalDevices,
      'onlineDevices': onlineDevices,
      'totalReadings': totalReadings,
      'alerts': alerts,
      'ledgerCount': ledgerCount,
      if (latest != null) 'latest': latest?.toJsonForProtocol(),
      'devices': devices.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedDashboardSummary$latest extends _isc.UndefinedSentinel
    implements _i80zs86k.Reading {
  const _UndefinedDashboardSummary$latest();
}

class _DashboardSummaryImpl extends DashboardSummary {
  _DashboardSummaryImpl({
    required int totalDevices,
    required int onlineDevices,
    required int totalReadings,
    required int alerts,
    required int ledgerCount,
    _i80zs86k.Reading? latest,
    required List<_ilo09f9g.Device> devices,
  }) : super._(
         totalDevices: totalDevices,
         onlineDevices: onlineDevices,
         totalReadings: totalReadings,
         alerts: alerts,
         ledgerCount: ledgerCount,
         latest: latest,
         devices: devices,
       );

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummary copyWith({
    int? totalDevices,
    int? onlineDevices,
    int? totalReadings,
    int? alerts,
    int? ledgerCount,
    _i80zs86k.Reading? latest = const _UndefinedDashboardSummary$latest(),
    List<_ilo09f9g.Device>? devices,
  }) {
    return DashboardSummary(
      totalDevices: totalDevices ?? this.totalDevices,
      onlineDevices: onlineDevices ?? this.onlineDevices,
      totalReadings: totalReadings ?? this.totalReadings,
      alerts: alerts ?? this.alerts,
      ledgerCount: ledgerCount ?? this.ledgerCount,
      latest: latest is _isc.UndefinedSentinel
          ? this.latest?.copyWith()
          : latest,
      devices: devices ?? this.devices.map((e0) => e0.copyWith()).toList(),
    );
  }
}
