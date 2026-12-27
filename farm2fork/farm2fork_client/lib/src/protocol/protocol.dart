/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:farm2fork_client/src/protocol/device.dart' as _iikc2hiw;
import 'package:farm2fork_client/src/protocol/ledger_entry.dart' as _is4xu1kp;
import 'package:farm2fork_client/src/protocol/reading.dart' as _ixejwsqw;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'api_exception.dart' as _iozummgq;
import 'auth_response.dart' as _iuyz7l8a;
import 'dashboard_summary.dart' as _ijes90i9;
import 'device.dart' as _ilo09f9g;
import 'device_create_result.dart' as _ixidstpl;
import 'f2f_user.dart' as _ibaqhzjp;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'ingest_result.dart' as _iznapyzc;
import 'ledger_entry.dart' as _ivha9tke;
import 'ledger_verification.dart' as _igha2mdm;
import 'reading.dart' as _i80zs86k;
import 'seed_result.dart' as _ix8iolvt;
import 'user_dto.dart' as _iy6i0epc;
export 'api_exception.dart';
export 'auth_response.dart';
export 'dashboard_summary.dart';
export 'device.dart';
export 'device_create_result.dart';
export 'f2f_user.dart';
export 'greetings/greeting.dart';
export 'ingest_result.dart';
export 'ledger_entry.dart';
export 'ledger_verification.dart';
export 'reading.dart';
export 'seed_result.dart';
export 'user_dto.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iozummgq.ApiException>,
          _isc.getType<_iuyz7l8a.AuthResponse>,
          _isc.getType<_ijes90i9.DashboardSummary>,
          _isc.getType<_ilo09f9g.Device>,
          _isc.getType<_ixidstpl.DeviceCreateResult>,
          _isc.getType<_ibaqhzjp.F2fUser>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iznapyzc.IngestResult>,
          _isc.getType<_ivha9tke.LedgerEntry>,
          _isc.getType<_igha2mdm.LedgerVerification>,
          _isc.getType<_i80zs86k.Reading>,
          _isc.getType<_ix8iolvt.SeedResult>,
          _isc.getType<_iy6i0epc.UserDto>,
          _isc.getType<_iozummgq.ApiException?>,
          _isc.getType<_iuyz7l8a.AuthResponse?>,
          _isc.getType<_ijes90i9.DashboardSummary?>,
          _isc.getType<_ilo09f9g.Device?>,
          _isc.getType<_ixidstpl.DeviceCreateResult?>,
          _isc.getType<_ibaqhzjp.F2fUser?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iznapyzc.IngestResult?>,
          _isc.getType<_ivha9tke.LedgerEntry?>,
          _isc.getType<_igha2mdm.LedgerVerification?>,
          _isc.getType<_i80zs86k.Reading?>,
          _isc.getType<_ix8iolvt.SeedResult?>,
          _isc.getType<_iy6i0epc.UserDto?>,
          _isc.getType<List<_ilo09f9g.Device>>,
          _isc.getType<List<_iikc2hiw.Device>>,
          _isc.getType<List<_is4xu1kp.LedgerEntry>>,
          _isc.getType<List<_ixejwsqw.Reading>>,
        ],
        modules: const [],
        classNames: const [
          'ApiException',
          'AuthResponse',
          'DashboardSummary',
          'Device',
          'DeviceCreateResult',
          'F2fUser',
          'Greeting',
          'IngestResult',
          'LedgerEntry',
          'LedgerVerification',
          'Reading',
          'SeedResult',
          'UserDto',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iozummgq.ApiException) {
      return _iozummgq.ApiException.fromJson(data) as T;
    }
    if (t == _iuyz7l8a.AuthResponse) {
      return _iuyz7l8a.AuthResponse.fromJson(data) as T;
    }
    if (t == _ijes90i9.DashboardSummary) {
      return _ijes90i9.DashboardSummary.fromJson(data) as T;
    }
    if (t == _ilo09f9g.Device) {
      return _ilo09f9g.Device.fromJson(data) as T;
    }
    if (t == _ixidstpl.DeviceCreateResult) {
      return _ixidstpl.DeviceCreateResult.fromJson(data) as T;
    }
    if (t == _ibaqhzjp.F2fUser) {
      return _ibaqhzjp.F2fUser.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iznapyzc.IngestResult) {
      return _iznapyzc.IngestResult.fromJson(data) as T;
    }
    if (t == _ivha9tke.LedgerEntry) {
      return _ivha9tke.LedgerEntry.fromJson(data) as T;
    }
    if (t == _igha2mdm.LedgerVerification) {
      return _igha2mdm.LedgerVerification.fromJson(data) as T;
    }
    if (t == _i80zs86k.Reading) {
      return _i80zs86k.Reading.fromJson(data) as T;
    }
    if (t == _ix8iolvt.SeedResult) {
      return _ix8iolvt.SeedResult.fromJson(data) as T;
    }
    if (t == _iy6i0epc.UserDto) {
      return _iy6i0epc.UserDto.fromJson(data) as T;
    }
    if (t == _isc.getType<_iozummgq.ApiException?>()) {
      return (data != null ? _iozummgq.ApiException.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuyz7l8a.AuthResponse?>()) {
      return (data != null ? _iuyz7l8a.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilo09f9g.Device?>()) {
      return (data != null ? _ilo09f9g.Device.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixidstpl.DeviceCreateResult?>()) {
      return (data != null ? _ixidstpl.DeviceCreateResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ibaqhzjp.F2fUser?>()) {
      return (data != null ? _ibaqhzjp.F2fUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iznapyzc.IngestResult?>()) {
      return (data != null ? _iznapyzc.IngestResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivha9tke.LedgerEntry?>()) {
      return (data != null ? _ivha9tke.LedgerEntry.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igha2mdm.LedgerVerification?>()) {
      return (data != null ? _igha2mdm.LedgerVerification.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i80zs86k.Reading?>()) {
      return (data != null ? _i80zs86k.Reading.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ix8iolvt.SeedResult?>()) {
      return (data != null ? _ix8iolvt.SeedResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iy6i0epc.UserDto?>()) {
      return (data != null ? _iy6i0epc.UserDto.fromJson(data) : null) as T;
    }
    if (t == List<_ilo09f9g.Device>) {
      return (data as List)
              .map((e) => deserialize<_ilo09f9g.Device>(e))
              .toList()
          as T;
    }
    if (t == List<_iikc2hiw.Device>) {
      return (data as List)
              .map((e) => deserialize<_iikc2hiw.Device>(e))
              .toList()
          as T;
    }
    if (t == List<_is4xu1kp.LedgerEntry>) {
      return (data as List)
              .map((e) => deserialize<_is4xu1kp.LedgerEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_ixejwsqw.Reading>) {
      return (data as List)
              .map((e) => deserialize<_ixejwsqw.Reading>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iozummgq.ApiException => 'ApiException',
      _iuyz7l8a.AuthResponse => 'AuthResponse',
      _ijes90i9.DashboardSummary => 'DashboardSummary',
      _ilo09f9g.Device => 'Device',
      _ixidstpl.DeviceCreateResult => 'DeviceCreateResult',
      _ibaqhzjp.F2fUser => 'F2fUser',
      _izw8z7ou.Greeting => 'Greeting',
      _iznapyzc.IngestResult => 'IngestResult',
      _ivha9tke.LedgerEntry => 'LedgerEntry',
      _igha2mdm.LedgerVerification => 'LedgerVerification',
      _i80zs86k.Reading => 'Reading',
      _ix8iolvt.SeedResult => 'SeedResult',
      _iy6i0epc.UserDto => 'UserDto',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('farm2fork.', '');
    }

    switch (data) {
      case _iozummgq.ApiException():
        return 'ApiException';
      case _iuyz7l8a.AuthResponse():
        return 'AuthResponse';
      case _ijes90i9.DashboardSummary():
        return 'DashboardSummary';
      case _ilo09f9g.Device():
        return 'Device';
      case _ixidstpl.DeviceCreateResult():
        return 'DeviceCreateResult';
      case _ibaqhzjp.F2fUser():
        return 'F2fUser';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iznapyzc.IngestResult():
        return 'IngestResult';
      case _ivha9tke.LedgerEntry():
        return 'LedgerEntry';
      case _igha2mdm.LedgerVerification():
        return 'LedgerVerification';
      case _i80zs86k.Reading():
        return 'Reading';
      case _ix8iolvt.SeedResult():
        return 'SeedResult';
      case _iy6i0epc.UserDto():
        return 'UserDto';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ApiException') {
      return deserialize<_iozummgq.ApiException>(data['data']);
    }
    if (dataClassName == 'AuthResponse') {
      return deserialize<_iuyz7l8a.AuthResponse>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_ijes90i9.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'Device') {
      return deserialize<_ilo09f9g.Device>(data['data']);
    }
    if (dataClassName == 'DeviceCreateResult') {
      return deserialize<_ixidstpl.DeviceCreateResult>(data['data']);
    }
    if (dataClassName == 'F2fUser') {
      return deserialize<_ibaqhzjp.F2fUser>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'IngestResult') {
      return deserialize<_iznapyzc.IngestResult>(data['data']);
    }
    if (dataClassName == 'LedgerEntry') {
      return deserialize<_ivha9tke.LedgerEntry>(data['data']);
    }
    if (dataClassName == 'LedgerVerification') {
      return deserialize<_igha2mdm.LedgerVerification>(data['data']);
    }
    if (dataClassName == 'Reading') {
      return deserialize<_i80zs86k.Reading>(data['data']);
    }
    if (dataClassName == 'SeedResult') {
      return deserialize<_ix8iolvt.SeedResult>(data['data']);
    }
    if (dataClassName == 'UserDto') {
      return deserialize<_iy6i0epc.UserDto>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'farm2fork';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
