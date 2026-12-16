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

/// A simplified document/text record stored in PostgreSQL for AccessAI.
abstract class Simplification
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Simplification._({
    this.id,
    required this.originalText,
    required this.simplifiedSummary,
    required this.actionSteps,
    required this.language,
    required this.category,
    required this.readingLevel,
    required this.createdAt,
  });

  factory Simplification({
    int? id,
    required String originalText,
    required String simplifiedSummary,
    required String actionSteps,
    required String language,
    required String category,
    required String readingLevel,
    required DateTime createdAt,
  }) = _SimplificationImpl;

  factory Simplification.fromJson(Map<String, dynamic> jsonSerialization) {
    return Simplification(
      id: jsonSerialization['id'] as int?,
      originalText: jsonSerialization['originalText'] as String,
      simplifiedSummary: jsonSerialization['simplifiedSummary'] as String,
      actionSteps: jsonSerialization['actionSteps'] as String,
      language: jsonSerialization['language'] as String,
      category: jsonSerialization['category'] as String,
      readingLevel: jsonSerialization['readingLevel'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = SimplificationTable();

  static const db = SimplificationRepository._();

  @override
  int? id;

  /// The original complex input text.
  String originalText;

  /// Plain-language summary generated for accessibility.
  String simplifiedSummary;

  /// Numbered action steps extracted from the text.
  String actionSteps;

  /// Target language (e.g. English, Hindi, Hinglish, Spanish).
  String language;

  /// Document category (Civic, Medical, Legal, Education, General).
  String category;

  /// Reading level (Simple, Ultra-Simple).
  String readingLevel;

  /// Timestamp when the simplification was created.
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Simplification]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Simplification copyWith({
    int? id,
    String? originalText,
    String? simplifiedSummary,
    String? actionSteps,
    String? language,
    String? category,
    String? readingLevel,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Simplification',
      if (id != null) 'id': id,
      'originalText': originalText,
      'simplifiedSummary': simplifiedSummary,
      'actionSteps': actionSteps,
      'language': language,
      'category': category,
      'readingLevel': readingLevel,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Simplification',
      if (id != null) 'id': id,
      'originalText': originalText,
      'simplifiedSummary': simplifiedSummary,
      'actionSteps': actionSteps,
      'language': language,
      'category': category,
      'readingLevel': readingLevel,
      'createdAt': createdAt.toJson(),
    };
  }

  static SimplificationInclude include() {
    return SimplificationInclude._();
  }

  static SimplificationIncludeList includeList({
    _is.WhereExpressionBuilder<SimplificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SimplificationTable>? orderBy,
    _is.OrderByListBuilder<SimplificationTable>? orderByList,
    SimplificationInclude? include,
  }) {
    return SimplificationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Simplification.t),
      orderByList: orderByList?.call(Simplification.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SimplificationImpl extends Simplification {
  _SimplificationImpl({
    int? id,
    required String originalText,
    required String simplifiedSummary,
    required String actionSteps,
    required String language,
    required String category,
    required String readingLevel,
    required DateTime createdAt,
  }) : super._(
         id: id,
         originalText: originalText,
         simplifiedSummary: simplifiedSummary,
         actionSteps: actionSteps,
         language: language,
         category: category,
         readingLevel: readingLevel,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Simplification]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Simplification copyWith({
    Object? id = _Undefined,
    String? originalText,
    String? simplifiedSummary,
    String? actionSteps,
    String? language,
    String? category,
    String? readingLevel,
    DateTime? createdAt,
  }) {
    return Simplification(
      id: id is int? ? id : this.id,
      originalText: originalText ?? this.originalText,
      simplifiedSummary: simplifiedSummary ?? this.simplifiedSummary,
      actionSteps: actionSteps ?? this.actionSteps,
      language: language ?? this.language,
      category: category ?? this.category,
      readingLevel: readingLevel ?? this.readingLevel,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class SimplificationUpdateTable extends _is.UpdateTable<SimplificationTable> {
  SimplificationUpdateTable(super.table);

  _is.ColumnValue<String, String> originalText(String value) => _is.ColumnValue(
    table.originalText,
    value,
  );

  _is.ColumnValue<String, String> simplifiedSummary(String value) =>
      _is.ColumnValue(
        table.simplifiedSummary,
        value,
      );

  _is.ColumnValue<String, String> actionSteps(String value) => _is.ColumnValue(
    table.actionSteps,
    value,
  );

  _is.ColumnValue<String, String> language(String value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> readingLevel(String value) => _is.ColumnValue(
    table.readingLevel,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SimplificationTable extends _is.Table<int?> {
  SimplificationTable({super.tableRelation})
    : super(tableName: 'simplification') {
    updateTable = SimplificationUpdateTable(this);
    originalText = _is.ColumnString(
      'originalText',
      this,
    );
    simplifiedSummary = _is.ColumnString(
      'simplifiedSummary',
      this,
    );
    actionSteps = _is.ColumnString(
      'actionSteps',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    readingLevel = _is.ColumnString(
      'readingLevel',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final SimplificationUpdateTable updateTable;

  /// The original complex input text.
  late final _is.ColumnString originalText;

  /// Plain-language summary generated for accessibility.
  late final _is.ColumnString simplifiedSummary;

  /// Numbered action steps extracted from the text.
  late final _is.ColumnString actionSteps;

  /// Target language (e.g. English, Hindi, Hinglish, Spanish).
  late final _is.ColumnString language;

  /// Document category (Civic, Medical, Legal, Education, General).
  late final _is.ColumnString category;

  /// Reading level (Simple, Ultra-Simple).
  late final _is.ColumnString readingLevel;

  /// Timestamp when the simplification was created.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    originalText,
    simplifiedSummary,
    actionSteps,
    language,
    category,
    readingLevel,
    createdAt,
  ];
}

class SimplificationInclude extends _is.IncludeObject {
  SimplificationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Simplification.t;
}

class SimplificationIncludeList extends _is.IncludeList {
  SimplificationIncludeList._({
    _is.WhereExpressionBuilder<SimplificationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Simplification.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Simplification.t;
}

class SimplificationRepository {
  const SimplificationRepository._();

  /// Returns a list of [Simplification]s matching the given query parameters.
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
  Future<List<Simplification>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SimplificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SimplificationTable>? orderBy,
    _is.OrderByListBuilder<SimplificationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Simplification>(
      where: where?.call(Simplification.t),
      orderBy: orderBy?.call(Simplification.t),
      orderByList: orderByList?.call(Simplification.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Simplification]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Simplification.t`.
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
  _ida.Stream<List<Simplification>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SimplificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SimplificationTable>? orderBy,
    _is.OrderByListBuilder<SimplificationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Simplification>(
      where: where?.call(Simplification.t),
      orderBy: orderBy?.call(Simplification.t),
      orderByList: orderByList?.call(Simplification.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Simplification] matching the given query parameters.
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
  Future<Simplification?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SimplificationTable>? where,
    int? offset,
    _is.OrderByBuilder<SimplificationTable>? orderBy,
    _is.OrderByListBuilder<SimplificationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Simplification>(
      where: where?.call(Simplification.t),
      orderBy: orderBy?.call(Simplification.t),
      orderByList: orderByList?.call(Simplification.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Simplification] by its [id] or null if no such row exists.
  Future<Simplification?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Simplification>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Simplification]s in the list and returns the inserted rows.
  ///
  /// The returned [Simplification]s will have their `id` fields set.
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
  Future<List<Simplification>> insert(
    _is.DatabaseSession session,
    List<Simplification> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Simplification>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Simplification] and returns the inserted row.
  ///
  /// The returned [Simplification] will have its `id` field set.
  Future<Simplification> insertRow(
    _is.DatabaseSession session,
    Simplification row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Simplification>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Simplification]s in the list and returns the resulting rows.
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
  /// The returned [Simplification]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Simplification>> upsert(
    _is.DatabaseSession session,
    List<Simplification> rows, {
    required _is.ColumnSelections<SimplificationTable> conflictColumns,
    _is.ColumnSelections<SimplificationTable>? updateColumns,
    _is.WhereExpressionBuilder<SimplificationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Simplification>(
      rows,
      conflictColumns: conflictColumns(Simplification.t),
      updateColumns: updateColumns?.call(Simplification.t),
      updateWhere: updateWhere?.call(Simplification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Simplification] and returns the resulting row.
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
  /// The returned [Simplification] will have its `id` field set.
  Future<Simplification?> upsertRow(
    _is.DatabaseSession session,
    Simplification row, {
    required _is.ColumnSelections<SimplificationTable> conflictColumns,
    _is.ColumnSelections<SimplificationTable>? updateColumns,
    _is.WhereExpressionBuilder<SimplificationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Simplification>(
      row,
      conflictColumns: conflictColumns(Simplification.t),
      updateColumns: updateColumns?.call(Simplification.t),
      updateWhere: updateWhere?.call(Simplification.t),
      transaction: transaction,
    );
  }

  /// Updates all [Simplification]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Simplification>> update(
    _is.DatabaseSession session,
    List<Simplification> rows, {
    _is.ColumnSelections<SimplificationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Simplification>(
      rows,
      columns: columns?.call(Simplification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Simplification]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Simplification> updateRow(
    _is.DatabaseSession session,
    Simplification row, {
    _is.ColumnSelections<SimplificationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Simplification>(
      row,
      columns: columns?.call(Simplification.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Simplification] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Simplification?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SimplificationUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Simplification>(
      id,
      columnValues: columnValues(Simplification.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Simplification]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Simplification>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SimplificationUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SimplificationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SimplificationTable>? orderBy,
    _is.OrderByListBuilder<SimplificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Simplification>(
      columnValues: columnValues(Simplification.t.updateTable),
      where: where(Simplification.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Simplification.t),
      orderByList: orderByList?.call(Simplification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Simplification]s in the list and returns the deleted rows.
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
  Future<List<Simplification>> delete(
    _is.DatabaseSession session,
    List<Simplification> rows, {
    _is.OrderByBuilder<SimplificationTable>? orderBy,
    _is.OrderByListBuilder<SimplificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Simplification>(
      rows,
      orderBy: orderBy?.call(Simplification.t),
      orderByList: orderByList?.call(Simplification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Simplification].
  Future<Simplification> deleteRow(
    _is.DatabaseSession session,
    Simplification row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Simplification>(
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
  Future<List<Simplification>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SimplificationTable> where,
    _is.OrderByBuilder<SimplificationTable>? orderBy,
    _is.OrderByListBuilder<SimplificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Simplification>(
      where: where(Simplification.t),
      orderBy: orderBy?.call(Simplification.t),
      orderByList: orderByList?.call(Simplification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SimplificationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Simplification>(
      where: where?.call(Simplification.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Simplification] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SimplificationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Simplification>(
      where: where(Simplification.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
