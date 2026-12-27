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

/// User account for Farm2Fork dashboard authentication.
abstract class F2fUser
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  F2fUser._({
    this.id,
    required this.name,
    required this.email,
    this.passwordHash,
    required this.role,
    required this.createdAt,
  });

  factory F2fUser({
    int? id,
    required String name,
    required String email,
    String? passwordHash,
    required String role,
    required DateTime createdAt,
  }) = _F2fUserImpl;

  factory F2fUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return F2fUser(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      email: jsonSerialization['email'] as String,
      passwordHash: jsonSerialization['passwordHash'] as String?,
      role: jsonSerialization['role'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = F2fUserTable();

  static const db = F2fUserRepository._();

  @override
  int? id;

  String name;

  String email;

  String? passwordHash;

  String role;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [F2fUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  F2fUser copyWith({
    int? id,
    String? name,
    String? email,
    String? passwordHash,
    String? role,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'F2fUser',
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      if (passwordHash != null) 'passwordHash': passwordHash,
      'role': role,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'F2fUser',
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'role': role,
      'createdAt': createdAt.toJson(),
    };
  }

  static F2fUserInclude include() {
    return F2fUserInclude._();
  }

  static F2fUserIncludeList includeList({
    _is.WhereExpressionBuilder<F2fUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<F2fUserTable>? orderBy,
    _is.OrderByListBuilder<F2fUserTable>? orderByList,
    F2fUserInclude? include,
  }) {
    return F2fUserIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(F2fUser.t),
      orderByList: orderByList?.call(F2fUser.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _F2fUserImpl extends F2fUser {
  _F2fUserImpl({
    int? id,
    required String name,
    required String email,
    String? passwordHash,
    required String role,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         email: email,
         passwordHash: passwordHash,
         role: role,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [F2fUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  F2fUser copyWith({
    Object? id = _Undefined,
    String? name,
    String? email,
    Object? passwordHash = _Undefined,
    String? role,
    DateTime? createdAt,
  }) {
    return F2fUser(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      passwordHash: passwordHash is String? ? passwordHash : this.passwordHash,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class F2fUserUpdateTable extends _is.UpdateTable<F2fUserTable> {
  F2fUserUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> passwordHash(String? value) =>
      _is.ColumnValue(
        table.passwordHash,
        value,
      );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class F2fUserTable extends _is.Table<int?> {
  F2fUserTable({super.tableRelation}) : super(tableName: 'f2f_users') {
    updateTable = F2fUserUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    passwordHash = _is.ColumnString(
      'passwordHash',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final F2fUserUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString email;

  late final _is.ColumnString passwordHash;

  late final _is.ColumnString role;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    email,
    passwordHash,
    role,
    createdAt,
  ];
}

class F2fUserInclude extends _is.IncludeObject {
  F2fUserInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => F2fUser.t;
}

class F2fUserIncludeList extends _is.IncludeList {
  F2fUserIncludeList._({
    _is.WhereExpressionBuilder<F2fUserTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(F2fUser.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => F2fUser.t;
}

class F2fUserRepository {
  const F2fUserRepository._();

  /// Returns a list of [F2fUser]s matching the given query parameters.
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
  Future<List<F2fUser>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<F2fUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<F2fUserTable>? orderBy,
    _is.OrderByListBuilder<F2fUserTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<F2fUser>(
      where: where?.call(F2fUser.t),
      orderBy: orderBy?.call(F2fUser.t),
      orderByList: orderByList?.call(F2fUser.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [F2fUser]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `F2fUser.t`.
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
  _ida.Stream<List<F2fUser>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<F2fUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<F2fUserTable>? orderBy,
    _is.OrderByListBuilder<F2fUserTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<F2fUser>(
      where: where?.call(F2fUser.t),
      orderBy: orderBy?.call(F2fUser.t),
      orderByList: orderByList?.call(F2fUser.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [F2fUser] matching the given query parameters.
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
  Future<F2fUser?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<F2fUserTable>? where,
    int? offset,
    _is.OrderByBuilder<F2fUserTable>? orderBy,
    _is.OrderByListBuilder<F2fUserTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<F2fUser>(
      where: where?.call(F2fUser.t),
      orderBy: orderBy?.call(F2fUser.t),
      orderByList: orderByList?.call(F2fUser.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [F2fUser] by its [id] or null if no such row exists.
  Future<F2fUser?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<F2fUser>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [F2fUser]s in the list and returns the inserted rows.
  ///
  /// The returned [F2fUser]s will have their `id` fields set.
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
  Future<List<F2fUser>> insert(
    _is.DatabaseSession session,
    List<F2fUser> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<F2fUser>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [F2fUser] and returns the inserted row.
  ///
  /// The returned [F2fUser] will have its `id` field set.
  Future<F2fUser> insertRow(
    _is.DatabaseSession session,
    F2fUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<F2fUser>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [F2fUser]s in the list and returns the resulting rows.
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
  /// The returned [F2fUser]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<F2fUser>> upsert(
    _is.DatabaseSession session,
    List<F2fUser> rows, {
    required _is.ColumnSelections<F2fUserTable> conflictColumns,
    _is.ColumnSelections<F2fUserTable>? updateColumns,
    _is.WhereExpressionBuilder<F2fUserTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<F2fUser>(
      rows,
      conflictColumns: conflictColumns(F2fUser.t),
      updateColumns: updateColumns?.call(F2fUser.t),
      updateWhere: updateWhere?.call(F2fUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [F2fUser] and returns the resulting row.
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
  /// The returned [F2fUser] will have its `id` field set.
  Future<F2fUser?> upsertRow(
    _is.DatabaseSession session,
    F2fUser row, {
    required _is.ColumnSelections<F2fUserTable> conflictColumns,
    _is.ColumnSelections<F2fUserTable>? updateColumns,
    _is.WhereExpressionBuilder<F2fUserTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<F2fUser>(
      row,
      conflictColumns: conflictColumns(F2fUser.t),
      updateColumns: updateColumns?.call(F2fUser.t),
      updateWhere: updateWhere?.call(F2fUser.t),
      transaction: transaction,
    );
  }

  /// Updates all [F2fUser]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<F2fUser>> update(
    _is.DatabaseSession session,
    List<F2fUser> rows, {
    _is.ColumnSelections<F2fUserTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<F2fUser>(
      rows,
      columns: columns?.call(F2fUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [F2fUser]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<F2fUser> updateRow(
    _is.DatabaseSession session,
    F2fUser row, {
    _is.ColumnSelections<F2fUserTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<F2fUser>(
      row,
      columns: columns?.call(F2fUser.t),
      transaction: transaction,
    );
  }

  /// Updates a single [F2fUser] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<F2fUser?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<F2fUserUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<F2fUser>(
      id,
      columnValues: columnValues(F2fUser.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [F2fUser]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<F2fUser>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<F2fUserUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<F2fUserTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<F2fUserTable>? orderBy,
    _is.OrderByListBuilder<F2fUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<F2fUser>(
      columnValues: columnValues(F2fUser.t.updateTable),
      where: where(F2fUser.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(F2fUser.t),
      orderByList: orderByList?.call(F2fUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [F2fUser]s in the list and returns the deleted rows.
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
  Future<List<F2fUser>> delete(
    _is.DatabaseSession session,
    List<F2fUser> rows, {
    _is.OrderByBuilder<F2fUserTable>? orderBy,
    _is.OrderByListBuilder<F2fUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<F2fUser>(
      rows,
      orderBy: orderBy?.call(F2fUser.t),
      orderByList: orderByList?.call(F2fUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [F2fUser].
  Future<F2fUser> deleteRow(
    _is.DatabaseSession session,
    F2fUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<F2fUser>(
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
  Future<List<F2fUser>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<F2fUserTable> where,
    _is.OrderByBuilder<F2fUserTable>? orderBy,
    _is.OrderByListBuilder<F2fUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<F2fUser>(
      where: where(F2fUser.t),
      orderBy: orderBy?.call(F2fUser.t),
      orderByList: orderByList?.call(F2fUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<F2fUserTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<F2fUser>(
      where: where?.call(F2fUser.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [F2fUser] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<F2fUserTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<F2fUser>(
      where: where(F2fUser.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
