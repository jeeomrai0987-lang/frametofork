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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

/// Environmental sensor reading recorded by an IoT node.
abstract class Reading
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    this.encryptedPayload,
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
    String? encryptedPayload,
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
      recordedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
      receivedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
      alert: _is.BoolJsonExtension.fromJson(jsonSerialization['alert']),
      encryptedPayload: jsonSerialization['encryptedPayload'] as String?,
      ledgerHash: jsonSerialization['ledgerHash'] as String?,
    );
  }

  static final t = ReadingTable();

  static const db = ReadingRepository._();

  @override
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

  String? encryptedPayload;

  String? ledgerHash;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Reading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    String? encryptedPayload,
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
      if (encryptedPayload != null) 'encryptedPayload': encryptedPayload,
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

  static ReadingInclude include() {
    return ReadingInclude._();
  }

  static ReadingIncludeList includeList({
    _is.WhereExpressionBuilder<ReadingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReadingTable>? orderBy,
    _is.OrderByListBuilder<ReadingTable>? orderByList,
    ReadingInclude? include,
  }) {
    return ReadingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Reading.t),
      orderByList: orderByList?.call(Reading.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
    String? encryptedPayload,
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
         encryptedPayload: encryptedPayload,
         ledgerHash: ledgerHash,
       );

  /// Returns a shallow copy of this [Reading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    Object? encryptedPayload = _Undefined,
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
      encryptedPayload: encryptedPayload is String?
          ? encryptedPayload
          : this.encryptedPayload,
      ledgerHash: ledgerHash is String? ? ledgerHash : this.ledgerHash,
    );
  }
}

class ReadingUpdateTable extends _is.UpdateTable<ReadingTable> {
  ReadingUpdateTable(super.table);

  _is.ColumnValue<String, String> deviceId(String value) => _is.ColumnValue(
    table.deviceId,
    value,
  );

  _is.ColumnValue<double, double> temperature(double value) => _is.ColumnValue(
    table.temperature,
    value,
  );

  _is.ColumnValue<double, double> humidity(double value) => _is.ColumnValue(
    table.humidity,
    value,
  );

  _is.ColumnValue<double, double> ethylene(double value) => _is.ColumnValue(
    table.ethylene,
    value,
  );

  _is.ColumnValue<double, double> latitude(double? value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double? value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> recordedAt(DateTime value) =>
      _is.ColumnValue(
        table.recordedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> receivedAt(DateTime value) =>
      _is.ColumnValue(
        table.receivedAt,
        value,
      );

  _is.ColumnValue<bool, bool> alert(bool value) => _is.ColumnValue(
    table.alert,
    value,
  );

  _is.ColumnValue<String, String> encryptedPayload(String? value) =>
      _is.ColumnValue(
        table.encryptedPayload,
        value,
      );

  _is.ColumnValue<String, String> ledgerHash(String? value) => _is.ColumnValue(
    table.ledgerHash,
    value,
  );
}

class ReadingTable extends _is.Table<int?> {
  ReadingTable({super.tableRelation}) : super(tableName: 'readings') {
    updateTable = ReadingUpdateTable(this);
    deviceId = _is.ColumnString(
      'deviceId',
      this,
    );
    temperature = _is.ColumnDouble(
      'temperature',
      this,
    );
    humidity = _is.ColumnDouble(
      'humidity',
      this,
    );
    ethylene = _is.ColumnDouble(
      'ethylene',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    recordedAt = _is.ColumnDateTime(
      'recordedAt',
      this,
    );
    receivedAt = _is.ColumnDateTime(
      'receivedAt',
      this,
    );
    alert = _is.ColumnBool(
      'alert',
      this,
    );
    encryptedPayload = _is.ColumnString(
      'encryptedPayload',
      this,
    );
    ledgerHash = _is.ColumnString(
      'ledgerHash',
      this,
    );
  }

  late final ReadingUpdateTable updateTable;

  late final _is.ColumnString deviceId;

  late final _is.ColumnDouble temperature;

  late final _is.ColumnDouble humidity;

  late final _is.ColumnDouble ethylene;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnDateTime recordedAt;

  late final _is.ColumnDateTime receivedAt;

  late final _is.ColumnBool alert;

  late final _is.ColumnString encryptedPayload;

  late final _is.ColumnString ledgerHash;

  @override
  List<_is.Column> get columns => [
    id,
    deviceId,
    temperature,
    humidity,
    ethylene,
    latitude,
    longitude,
    recordedAt,
    receivedAt,
    alert,
    encryptedPayload,
    ledgerHash,
  ];
}

class ReadingInclude extends _is.IncludeObject {
  ReadingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Reading.t;
}

class ReadingIncludeList extends _is.IncludeList {
  ReadingIncludeList._({
    _is.WhereExpressionBuilder<ReadingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Reading.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Reading.t;
}

class ReadingRepository {
  const ReadingRepository._();

  /// Returns a list of [Reading]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Reading>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReadingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReadingTable>? orderBy,
    _is.OrderByListBuilder<ReadingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Reading>(
      where: where?.call(Reading.t),
      orderBy: orderBy?.call(Reading.t),
      orderByList: orderByList?.call(Reading.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Reading]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Reading.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Reading>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReadingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReadingTable>? orderBy,
    _is.OrderByListBuilder<ReadingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Reading>(
      where: where?.call(Reading.t),
      orderBy: orderBy?.call(Reading.t),
      orderByList: orderByList?.call(Reading.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Reading] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Reading?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReadingTable>? where,
    int? offset,
    _is.OrderByBuilder<ReadingTable>? orderBy,
    _is.OrderByListBuilder<ReadingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Reading>(
      where: where?.call(Reading.t),
      orderBy: orderBy?.call(Reading.t),
      orderByList: orderByList?.call(Reading.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Reading] by its [id] or null if no such row exists.
  Future<Reading?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Reading>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Reading]s in the list and returns the inserted rows.
  ///
  /// The returned [Reading]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Reading>> insert(
    _is.DatabaseSession session,
    List<Reading> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Reading>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Reading] and returns the inserted row.
  ///
  /// The returned [Reading] will have its `id` field set.
  Future<Reading> insertRow(
    _is.DatabaseSession session,
    Reading row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Reading>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Reading]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Reading]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Reading>> upsert(
    _is.DatabaseSession session,
    List<Reading> rows, {
    required _is.ColumnSelections<ReadingTable> conflictColumns,
    _is.ColumnSelections<ReadingTable>? updateColumns,
    _is.WhereExpressionBuilder<ReadingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Reading>(
      rows,
      conflictColumns: conflictColumns(Reading.t),
      updateColumns: updateColumns?.call(Reading.t),
      updateWhere: updateWhere?.call(Reading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Reading] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Reading] will have its `id` field set.
  Future<Reading?> upsertRow(
    _is.DatabaseSession session,
    Reading row, {
    required _is.ColumnSelections<ReadingTable> conflictColumns,
    _is.ColumnSelections<ReadingTable>? updateColumns,
    _is.WhereExpressionBuilder<ReadingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Reading>(
      row,
      conflictColumns: conflictColumns(Reading.t),
      updateColumns: updateColumns?.call(Reading.t),
      updateWhere: updateWhere?.call(Reading.t),
      transaction: transaction,
    );
  }

  /// Updates all [Reading]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Reading>> update(
    _is.DatabaseSession session,
    List<Reading> rows, {
    _is.ColumnSelections<ReadingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Reading>(
      rows,
      columns: columns?.call(Reading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Reading]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Reading> updateRow(
    _is.DatabaseSession session,
    Reading row, {
    _is.ColumnSelections<ReadingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Reading>(
      row,
      columns: columns?.call(Reading.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Reading] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Reading?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ReadingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Reading>(
      id,
      columnValues: columnValues(Reading.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Reading]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Reading>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ReadingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ReadingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReadingTable>? orderBy,
    _is.OrderByListBuilder<ReadingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Reading>(
      columnValues: columnValues(Reading.t.updateTable),
      where: where(Reading.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Reading.t),
      orderByList: orderByList?.call(Reading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Reading]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Reading>> delete(
    _is.DatabaseSession session,
    List<Reading> rows, {
    _is.OrderByBuilder<ReadingTable>? orderBy,
    _is.OrderByListBuilder<ReadingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Reading>(
      rows,
      orderBy: orderBy?.call(Reading.t),
      orderByList: orderByList?.call(Reading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Reading].
  Future<Reading> deleteRow(
    _is.DatabaseSession session,
    Reading row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Reading>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Reading>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReadingTable> where,
    _is.OrderByBuilder<ReadingTable>? orderBy,
    _is.OrderByListBuilder<ReadingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Reading>(
      where: where(Reading.t),
      orderBy: orderBy?.call(Reading.t),
      orderByList: orderByList?.call(Reading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReadingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Reading>(
      where: where?.call(Reading.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Reading] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReadingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Reading>(
      where: where(Reading.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
