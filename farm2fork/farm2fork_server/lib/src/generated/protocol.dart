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
import 'package:farm2fork_server/src/generated/device.dart' as _ig0nnctv;
import 'package:farm2fork_server/src/generated/ledger_entry.dart' as _isukvtm6;
import 'package:farm2fork_server/src/generated/reading.dart' as _ikmyk1w6;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iozummgq.ApiException>,
          _is.getType<_iuyz7l8a.AuthResponse>,
          _is.getType<_ijes90i9.DashboardSummary>,
          _is.getType<_ilo09f9g.Device>,
          _is.getType<_ixidstpl.DeviceCreateResult>,
          _is.getType<_ibaqhzjp.F2fUser>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iznapyzc.IngestResult>,
          _is.getType<_ivha9tke.LedgerEntry>,
          _is.getType<_igha2mdm.LedgerVerification>,
          _is.getType<_i80zs86k.Reading>,
          _is.getType<_ix8iolvt.SeedResult>,
          _is.getType<_iy6i0epc.UserDto>,
          _is.getType<_iozummgq.ApiException?>,
          _is.getType<_iuyz7l8a.AuthResponse?>,
          _is.getType<_ijes90i9.DashboardSummary?>,
          _is.getType<_ilo09f9g.Device?>,
          _is.getType<_ixidstpl.DeviceCreateResult?>,
          _is.getType<_ibaqhzjp.F2fUser?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iznapyzc.IngestResult?>,
          _is.getType<_ivha9tke.LedgerEntry?>,
          _is.getType<_igha2mdm.LedgerVerification?>,
          _is.getType<_i80zs86k.Reading?>,
          _is.getType<_ix8iolvt.SeedResult?>,
          _is.getType<_iy6i0epc.UserDto?>,
          _is.getType<List<_ilo09f9g.Device>>,
          _is.getType<List<_ig0nnctv.Device>>,
          _is.getType<List<_isukvtm6.LedgerEntry>>,
          _is.getType<List<_ikmyk1w6.Reading>>,
        ],
        modules: const [_isp.Protocol.new],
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'devices',
      dartName: 'Device',
      schema: 'public',
      module: 'farm2fork',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'deviceId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'location',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'apiKeyHash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'lastSeen',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'battery',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'devices_device_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deviceId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'f2f_users',
      dartName: 'F2fUser',
      schema: 'public',
      module: 'farm2fork',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'passwordHash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'f2f_users_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ledger_entries',
      dartName: 'LedgerEntry',
      schema: 'public',
      module: 'farm2fork',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'recordId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'deviceId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recordedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'payloadHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'previousHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'algorithm',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ledger_entries_sequence_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sequence',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ledger_entries_hash_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'hash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'readings',
      dartName: 'Reading',
      schema: 'public',
      module: 'farm2fork',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'deviceId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'temperature',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'humidity',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'ethylene',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'recordedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'alert',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'encryptedPayload',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'ledgerHash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'readings_device_recorded_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deviceId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recordedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_iozummgq.ApiException?>()) {
      return (data != null ? _iozummgq.ApiException.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuyz7l8a.AuthResponse?>()) {
      return (data != null ? _iuyz7l8a.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ilo09f9g.Device?>()) {
      return (data != null ? _ilo09f9g.Device.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixidstpl.DeviceCreateResult?>()) {
      return (data != null ? _ixidstpl.DeviceCreateResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibaqhzjp.F2fUser?>()) {
      return (data != null ? _ibaqhzjp.F2fUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iznapyzc.IngestResult?>()) {
      return (data != null ? _iznapyzc.IngestResult.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivha9tke.LedgerEntry?>()) {
      return (data != null ? _ivha9tke.LedgerEntry.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_igha2mdm.LedgerVerification?>()) {
      return (data != null ? _igha2mdm.LedgerVerification.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i80zs86k.Reading?>()) {
      return (data != null ? _i80zs86k.Reading.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ix8iolvt.SeedResult?>()) {
      return (data != null ? _ix8iolvt.SeedResult.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iy6i0epc.UserDto?>()) {
      return (data != null ? _iy6i0epc.UserDto.fromJson(data) : null) as T;
    }
    if (t == List<_ilo09f9g.Device>) {
      return (data as List)
              .map((e) => deserialize<_ilo09f9g.Device>(e))
              .toList()
          as T;
    }
    if (t == List<_ig0nnctv.Device>) {
      return (data as List)
              .map((e) => deserialize<_ig0nnctv.Device>(e))
              .toList()
          as T;
    }
    if (t == List<_isukvtm6.LedgerEntry>) {
      return (data as List)
              .map((e) => deserialize<_isukvtm6.LedgerEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_ikmyk1w6.Reading>) {
      return (data as List)
              .map((e) => deserialize<_ikmyk1w6.Reading>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ilo09f9g.Device:
        return _ilo09f9g.Device.t;
      case _ibaqhzjp.F2fUser:
        return _ibaqhzjp.F2fUser.t;
      case _ivha9tke.LedgerEntry:
        return _ivha9tke.LedgerEntry.t;
      case _i80zs86k.Reading:
        return _i80zs86k.Reading.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
