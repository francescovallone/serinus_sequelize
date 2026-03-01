// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

part of 'users.model.dart';

// **************************************************************************
// SequelizeModelGenerator
// **************************************************************************

// ignore_for_file: override_on_non_overriding_member, invalid_use_of_protected_member, avoid_renaming_method_parameters, annotate_overrides, curly_braces_in_flow_control_structures, non_constant_identifier_names, use_null_aware_elements, prefer_function_declarations_over_variables, invalid_use_of_internal_member, unused_element, unnecessary_cast

class UserModel extends Model {
  static final UserModel _instance = UserModel._internal();

  @override
  String get modelName => 'User';

  UserModel._internal();

  factory UserModel() {
    return _instance;
  }

  UserColumns get columns => UserColumns();
  @protected
  @override
  UserModel define(String modelName, Object sequelize) {
    super.define(modelName, sequelize);
    return this;
  }

  @protected
  @override
  List<ColumnDefinition> $getAttributes() {
    return [
      ColumnDefinition(
        name: 'id',
        type: DataType.INTEGER,
        autoIncrement: true,
        primaryKey: true,
      ),
      ColumnDefinition(
        name: 'username',
        type: DataType.STRING,
        allowNull: false,
      ),
      ColumnDefinition(
        name: 'is_active',
        type: DataType.BOOLEAN,
        columnName: 'is_active',
      ),
    ];
  }

  @protected
  @override
  Map<String, Map<String, dynamic>> $getAttributesJson() {
    return AttributeConverter.convertAttributesToJson($getAttributes());
  }

  @protected
  @override
  Map<String, dynamic> getOptionsJson() {
    final table = Table(timestamps: true, underscored: false);
    return table.toJson();
  }

  @override
  Future<List<UserValues>> findAll({
    QueryOperator Function(UserColumns user)? where,
    List<IncludeBuilder> Function(UserIncludeHelper includeUser)? include,
    dynamic order,
    dynamic group,
    int? limit,
    int? offset,
    QueryAttributes? attributes,
    bool? paranoid,
    Transaction? transaction,
  }) {
    const columns = UserColumns();
    const includeHelper = UserIncludeHelper();
    final query = Query.fromCallbacks(
      where: where,
      include: include,
      columns: columns,
      includeHelper: includeHelper,
      order: order,
      group: group,
      limit: limit,
      offset: offset,
      attributes: attributes,
      paranoid: paranoid,
    );
    return QueryEngine()
        .findAll(
          modelName: modelName,
          query: query,
          sequelize: sequelizeInstance,
          model: sequelizeModel,
          transaction: transaction,
        )
        .then(
          (results) => results.asMap().entries.map((entry) {
            final rowIndex = entry.key;
            final result = entry.value;
            final instance = UserValues.fromJson(
              result.data,
              operation: 'findAll',
              rowIndex: rowIndex,
            );
            instance.originalQuery = query;
            instance.setPreviousDataValues(instance.toJson());
            return instance;
          }).toList(),
        );
  }

  @override
  Future<UserValues?> findOne({
    QueryOperator Function(UserColumns user)? where,
    List<IncludeBuilder> Function(UserIncludeHelper includeUser)? include,
    dynamic order,
    dynamic group,
    int? limit,
    int? offset,
    QueryAttributes? attributes,
    bool? paranoid,
    Transaction? transaction,
  }) {
    const columns = UserColumns();
    const includeHelper = UserIncludeHelper();
    final query = Query.fromCallbacks(
      where: where,
      include: include,
      columns: columns,
      includeHelper: includeHelper,
      order: order,
      group: group,
      limit: limit,
      offset: offset,
      attributes: attributes,
      paranoid: paranoid,
    );
    return QueryEngine()
        .findOne(
          modelName: modelName,
          query: query,
          sequelize: sequelizeInstance,
          model: sequelizeModel,
          transaction: transaction,
        )
        .then(
          (result) => result != null
              ? (() {
                  final instance = UserValues.fromJson(
                    result.data,
                    operation: 'findOne',
                  );
                  instance.originalQuery = query;
                  instance.setPreviousDataValues(instance.toJson());
                  return instance;
                })()
              : null,
        );
  }

  Future<UserValues> create(CreateUser createData, {Transaction? transaction}) {
    // Convert Create class to JSON (includes nested associations)
    final data = createData.toJson();

    // Build include list for associations
    final includeList = <IncludeBuilder>[];

    // Build query with include option if associations exist
    final query = Query(include: includeList.isNotEmpty ? includeList : null);

    return QueryEngine()
        .create(
          modelName: modelName,
          data: data,
          query: query,
          sequelize: sequelizeInstance,
          model: sequelizeModel,
          transaction: transaction,
        )
        .then((result) {
          final instance = UserValues.fromJson(
            result.data,
            operation: 'create',
          );
          instance.originalQuery = query;
          instance.setPreviousDataValues(instance.toJson());
          return instance;
        });
  }

  Future<int> update({
    String? username,
    bool? isActive,
    required QueryOperator Function(UserColumns user) where,
    Transaction? transaction,
  }) {
    final data = <String, dynamic>{};
    if (username != null) data['username'] = username;
    if (isActive != null) data['is_active'] = isActive;

    if (data.isEmpty) {
      throw ArgumentError('Data cannot be empty for update');
    }

    const columns = UserColumns();
    final query = Query.fromCallbacks(where: where, columns: columns);

    return QueryEngine().update(
      modelName: modelName,
      data: data,
      query: query,
      sequelize: sequelizeInstance,
      model: sequelizeModel,
      transaction: transaction,
    );
  }

  @override
  Future<int> count({
    QueryOperator Function(UserColumns user)? where,
    Transaction? transaction,
  }) {
    const columns = UserColumns();
    final query = Query.fromCallbacks(where: where, columns: columns);
    return QueryEngine().count(
      modelName: modelName,
      query: query,
      sequelize: sequelizeInstance,
      model: sequelizeModel,
      transaction: transaction,
    );
  }

  @override
  Future<num?> max(
    Column Function(UserColumns column) columnFn, {
    QueryOperator Function(UserColumns user)? where,
    Transaction? transaction,
  }) {
    final columns = UserColumns();
    final column = columnFn(columns);
    final query = Query.fromCallbacks(where: where, columns: columns);
    return QueryEngine().max(
      modelName: modelName,
      column: column.name,
      query: query,
      sequelize: sequelizeInstance,
      model: sequelizeModel,
      transaction: transaction,
    );
  }

  @override
  Future<num?> min(
    Column Function(UserColumns column) columnFn, {
    QueryOperator Function(UserColumns user)? where,
    Transaction? transaction,
  }) {
    final columns = UserColumns();
    final column = columnFn(columns);
    final query = Query.fromCallbacks(where: where, columns: columns);
    return QueryEngine().min(
      modelName: modelName,
      column: column.name,
      query: query,
      sequelize: sequelizeInstance,
      model: sequelizeModel,
      transaction: transaction,
    );
  }

  @override
  Future<num?> sum(
    Column Function(UserColumns column) columnFn, {
    QueryOperator Function(UserColumns user)? where,
    Transaction? transaction,
  }) {
    final columns = UserColumns();
    final column = columnFn(columns);
    final query = Query.fromCallbacks(where: where, columns: columns);
    return QueryEngine().sum(
      modelName: modelName,
      column: column.name,
      query: query,
      sequelize: sequelizeInstance,
      model: sequelizeModel,
      transaction: transaction,
    );
  }

  @override
  Future<int> destroy({
    QueryOperator Function(UserColumns user)? where,
    bool? force,
    int? limit,
    bool? individualHooks,
    Transaction? transaction,
  }) {
    const columns = UserColumns();
    final query = Query.fromCallbacks(where: where, columns: columns);
    final options = <String, dynamic>{
      ...query.toJson(),
      if (force != null) 'force': force,
      if (limit != null) 'limit': limit,
      if (individualHooks != null) 'individualHooks': individualHooks,
    };
    return QueryEngine().destroy(
      modelName: modelName,
      options: options,
      sequelize: sequelizeInstance,
      model: sequelizeModel,
      transaction: transaction,
    );
  }

  @override
  Future<void> truncate({
    bool? cascade,
    bool? restartIdentity,
    bool? force,
    Transaction? transaction,
  }) {
    final options = <String, dynamic>{
      if (cascade != null) 'cascade': cascade,
      if (restartIdentity != null) 'restartIdentity': restartIdentity,
      if (force != null) 'force': force,
    };
    return QueryEngine().truncate(
      modelName: modelName,
      options: options,
      sequelize: sequelizeInstance,
      model: sequelizeModel,
      transaction: transaction,
    );
  }

  @override
  Future<void> restore({
    QueryOperator Function(UserColumns user)? where,
    int? limit,
    bool? individualHooks,
    Transaction? transaction,
  }) {
    const columns = UserColumns();
    final query = Query.fromCallbacks(where: where, columns: columns);
    final options = <String, dynamic>{
      ...query.toJson(),
      if (limit != null) 'limit': limit,
      if (individualHooks != null) 'individualHooks': individualHooks,
      if (transaction != null) 'transaction': transaction,
    };
    return QueryEngine().restore(
      modelName: modelName,
      options: options,
      sequelize: sequelizeInstance,
      model: sequelizeModel,
      transaction: transaction,
    );
  }

  @protected
  @override
  dynamic getQueryBuilder() {
    return UserQuery();
  }

  @protected
  @override
  Future<void> associateModel({bool debug = false}) async {
    // No associations defined
  }
}

class UserValues with ReloadableMixin<UserValues> {
  int? id;
  String? username;
  bool? isActive;
  @override
  Query? originalQuery;

  Map<String, dynamic>? _previousDataValues;

  /// Get the previous data snapshot (used for change tracking)
  @protected
  Map<String, dynamic>? get previousDataValues => _previousDataValues;

  /// Set the previous data snapshot
  @protected
  void setPreviousDataValues(Map<String, dynamic>? data) {
    _previousDataValues = data;
  }

  UserValues({this.id, this.username, this.isActive});

  factory UserValues.fromJson(
    Map<String, dynamic> json, {
    String operation = 'unknown',
    int? rowIndex,
  }) {
    T? _p<T>(String key, T? Function(dynamic) parse, String type) => parseField(
      json[key],
      parse,
      model: 'UserValues',
      key: key,
      expectedType: type,
      operation: operation,
      rowIndex: rowIndex,
    );
    return UserValues(
      id: _p('id', parseIntValue, 'int'),
      username: _p('username', parseStringValue, 'String'),
      isActive: _p('is_active', parseBoolValue, 'bool'),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'username': username, 'is_active': isActive};
  }

  Map<String, dynamic>? where() {
    final keys = UserModel().getPrimaryKeys();
    if (keys.isEmpty) return null;

    final json = toJson();
    final whereClause = <String, dynamic>{};
    for (final key in keys) {
      final value = json[key];
      if (value != null) {
        whereClause[key] = value;
      }
    }
    return whereClause.isEmpty ? null : whereClause;
  }

  /// Merges instance primary key with optional where clause (Sequelize.js behavior)
  QueryOperator Function(UserColumns c) _mergeWhere(
    QueryOperator Function(UserColumns c)? where,
  ) {
    final pk = this.where();
    if (pk == null) {
      if (where != null) return where;
      throw ArgumentError('Where clause is required');
    }
    QueryOperator pkWhere(UserColumns c) => c.id.eq(pk['id']);
    return where != null
        ? (UserColumns c) => and([where(c), pkWhere(c)])
        : pkWhere;
  }

  /// Updates all instance fields from another instance (Sequelize.js behavior)
  void _updateFields(UserValues source) {
    id = source.id;
    username = source.username;
    isActive = source.isActive;
  }

  @override
  @protected
  Map<String, dynamic>? getPrimaryKeyMap() => where();

  @override
  @protected
  void copyFieldsFrom(UserValues source) => _updateFields(source);

  @override
  Future<UserValues?> reload({Transaction? transaction}) async {
    final pk = getPrimaryKeyMap();
    if (pk == null || pk.isEmpty) {
      throw StateError('Cannot reload: instance has no primary key values');
    }

    final result = await findByPrimaryKey(
      pk,
      originalQuery: originalQuery,
      transaction: transaction,
    );
    if (result == null) {
      return null;
    }

    copyFieldsFrom(result);
    // Preserve original query for future reloads
    originalQuery = result.originalQuery ?? originalQuery;
    // Update previousDataValues after reload to track current state
    setPreviousDataValues(toJson());

    return this as UserValues;
  }

  @override
  Future<UserValues?> findByPrimaryKey(
    Map<String, dynamic> pk, {
    Query? originalQuery,
    Transaction? transaction,
  }) async {
    QueryOperator pkWhere(UserColumns c) => c.id.eq(pk['id']);
    final q = originalQuery;
    return UserModel().findOne(
      where: pkWhere,
      transaction: transaction,
      include: q?.include != null ? (UserIncludeHelper _) => q!.include! : null,
      order: q?.order,
      group: q?.group,
      limit: q?.limit,
      offset: q?.offset,
      attributes: q?.attributes,
    );
  }

  /// Saves all changes made to this instance
  /// Returns the number of affected rows (0 if no changes, 1 if updated/created)
  Future<int> save({List<String>? fields, Transaction? transaction}) async {
    // Get current data from instance (before any reload)
    // This preserves user modifications
    final currentData = toJson();

    // Get primary key values
    final pkValues = getPrimaryKeyMap() ?? <String, dynamic>{};

    // If we have a primary key but no previousData, reload to get full data from DB
    // This ensures foreign keys and other fields are preserved when saving
    // Note: currentData is captured before reload to preserve user modifications
    if (pkValues.isNotEmpty && previousDataValues == null) {
      await reload(transaction: transaction);
    }

    // Get previous data values (null if new record)
    final previousData = previousDataValues;

    // Merge previousData with currentData to preserve foreign keys and other fields
    // This ensures fields that exist in DB but are null in current instance are preserved
    // Start with previousData, then overlay non-null values from currentData
    final mergedData = <String, dynamic>{...?previousData};
    for (final entry in currentData.entries) {
      // Only update with non-null values from currentData
      // This preserves previousData values when currentData has null
      if (entry.value != null) {
        mergedData[entry.key] = entry.value;
      }
    }

    // Filter to specified fields if provided
    // Always include primary key fields even if not in fields list (required for UPDATE)
    final dataToSave = (fields != null && fields.isNotEmpty)
        ? <String, dynamic>{
            'id': mergedData['id'],
            for (final f in fields)
              if (mergedData[f] != null && !pkValues.containsKey(f))
                f: mergedData[f],
          }
        : mergedData;

    // Call bridge save handler
    final result = await QueryEngine().save(
      modelName: UserModel().modelName,
      currentData: dataToSave,
      previousData: previousData,
      primaryKeyValues: pkValues,
      sequelize: UserModel().sequelizeInstance,
      model: UserModel().sequelizeModel,
      transaction: transaction,
    );

    // Update instance fields from result
    final updatedInstance = UserValues.fromJson(result.data, operation: 'save');
    _updateFields(updatedInstance);

    // Update previous data snapshot
    setPreviousDataValues(toJson());

    return 1; // save() always returns 1 if successful
  }

  /// Updates this instance with the provided data
  /// Returns the number of affected rows (0 if not found, 1 if updated)
  Future<int> update(
    Map<String, dynamic> data, {
    Transaction? transaction,
  }) async {
    if (data.isEmpty) {
      throw ArgumentError('Data cannot be empty for update');
    }

    final pkValues = getPrimaryKeyMap();
    if (pkValues == null || pkValues.isEmpty) {
      throw StateError('Cannot update: instance has no primary key values');
    }

    // Build primary key where clause
    final pkWhere = (UserColumns c) => c.id.eq(pkValues['id']);

    // Extract values from data map for named parameters
    final affectedRows = await UserModel().update(
      username: data['username'] as String?,
      isActive: data['is_active'] as bool?,
      where: pkWhere,
      transaction: transaction,
    );

    // Update local instance fields from provided data
    if (affectedRows > 0) {
      // Reload to get all updated values from database
      await reload(transaction: transaction);
    }

    return affectedRows;
  }

  /// Destroys this instance (deletes from database)
  /// For paranoid models, sets deletedAt unless force is true
  Future<void> destroy({bool? force, Transaction? transaction}) async {
    final pkValues = getPrimaryKeyMap();
    if (pkValues == null || pkValues.isEmpty) {
      throw StateError('Cannot destroy: instance has no primary key values');
    }

    final options = <String, dynamic>{};
    if (force != null) options['force'] = force;

    await QueryEngine().instanceDestroy(
      modelName: UserModel().modelName,
      primaryKeyValues: pkValues,
      options: options,
      sequelize: UserModel().sequelizeInstance,
      model: UserModel().sequelizeModel,
      transaction: transaction,
    );
  }

  /// Restores this soft-deleted instance (for paranoid models)
  Future<void> restore({Transaction? transaction}) async {
    final pkValues = getPrimaryKeyMap();
    if (pkValues == null || pkValues.isEmpty) {
      throw StateError('Cannot restore: instance has no primary key values');
    }

    await QueryEngine().instanceRestore(
      modelName: UserModel().modelName,
      primaryKeyValues: pkValues,
      sequelize: UserModel().sequelizeInstance,
      model: UserModel().sequelizeModel,
      transaction: transaction,
    );

    // Reload to get updated values (deletedAt should be null)
    await reload(transaction: transaction);
  }
}

class CreateUser {
  final String? username;
  final bool? isActive;

  CreateUser({this.username, this.isActive});

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (username != null) result['username'] = username;
    if (isActive != null) result['is_active'] = isActive;
    return result;
  }
}

class UpdateUser {
  final String? username;
  final bool? isActive;

  UpdateUser({this.username, this.isActive});

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (username != null) result['username'] = username;
    if (isActive != null) result['is_active'] = isActive;
    return result;
  }
}

/// Type-safe columns for User
/// Contains only column references for use in where clauses
class UserColumns {
  const UserColumns();

  final id = const Column<int>('id', DataType.INTEGER);
  final username = const Column<String>('username', DataType.STRING);
  final isActive = const Column<bool>('is_active', DataType.BOOLEAN);
}

/// Type-safe query builder for User
/// Extends UserColumns to provide column access plus associations
class UserQuery extends UserColumns {
  const UserQuery();

  IncludeBuilder<User> includeAll({bool nested = false}) {
    return IncludeBuilder<User>(all: true, nested: nested);
  }
}

/// Type-safe include helper for User
class UserIncludeHelper {
  const UserIncludeHelper();
}
