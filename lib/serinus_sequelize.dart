import 'package:sequelize_orm/sequelize_orm.dart';
import 'package:sequelize_orm/src/bridge/bridge_client.dart';
import 'package:serinus/serinus.dart';

class SequelizeModule extends Module implements Sequelize {
  final _sequelize = Sequelize();

  final SequelizeCoreOptions connection;
  final dynamic Function(String)? logging;
  final List<Model> models;
  final SequelizePoolOptions? pool;
  final bool debug;
  final bool normalizeJsonTypes;

  SequelizeModule._(
    this.connection,
    this.models, {
    this.logging,
    this.pool,
    this.debug = false,
    this.normalizeJsonTypes = true,
  });

  factory SequelizeModule.createInstance({
    required SequelizeCoreOptions connection,
    required List<Model> models,
    dynamic Function(String)? logging,
    SequelizePoolOptions? pool,
    bool debug = false,
    bool normalizeJsonTypes = true,
  }) {
    return SequelizeModule._(
      connection,
      models,
      logging: logging,
      pool: pool,
      debug: debug,
      normalizeJsonTypes: normalizeJsonTypes,
    );
  }

  static SequelizeFeatureModule features({required List<Type> entities}) {
    return SequelizeFeatureModule(entities);
  }

  @override
  Future<DynamicModule> registerAsync(ApplicationConfig config) async {
    final ds = _sequelize.createInstance(
      connection: connection,
      logging: logging,
      pool: pool,
      debug: debug,
      normalizeJsonTypes: normalizeJsonTypes,
    );

    await ds.initialize(models: models);

    _GlobalModelsRegistry.set({
      for (var model in models) model.runtimeType: model,
    });
    return DynamicModule(
      providers: [
        Provider.forValue<SequelizeModule>(this),
        Provider.forValue<Sequelize>(_sequelize),
      ],
      exports: [SequelizeModule, Sequelize],
    );
  }

  @protected
  @override
  void addModels(List<Model<dynamic>> models) => _sequelize.addModels(models);

  @override
  Future<void> authenticate() => _sequelize.authenticate();

  @override
  BridgeClient get bridge => _sequelize.bridge;

  @override
  Future<void> close() => _sequelize.close();

  @override
  Sequelize createInstance({
    required SequelizeCoreOptions connection,
    Function(String sql)? logging,
    SequelizePoolOptions? pool,
    bool debug = false,
    bool normalizeJsonTypes = true,
  }) {
    return _sequelize.createInstance(
      connection: connection,
      logging: logging,
      pool: pool,
      debug: debug,
      normalizeJsonTypes: normalizeJsonTypes,
    );
  }

  @override
  void define(
    String name,
    Map<String, Map<String, dynamic>> attributes,
    Map<String, dynamic> options,
  ) => _sequelize.define(name, attributes, options);

  @override
  Future<void> destroyAll({bool? force, bool? individualHooks}) =>
      _sequelize.destroyAll(force: force, individualHooks: individualHooks);

  @override
  Model<dynamic>? getModel(String name) => _sequelize.getModel(name);

  @override
  Future<void> initialize({required List<Model<dynamic>> models}) =>
      _sequelize.initialize(models: models);

  @protected
  @override
  void log(String message) => _sequelize.log(message);

  @override
  Future<Transaction> startUnmanagedTransaction() =>
      _sequelize.startUnmanagedTransaction();

  @override
  Future<void> sync({bool force = false, bool alter = false}) =>
      _sequelize.sync(force: force, alter: alter);

  @override
  Future<T> transaction<T>(
    Future<T> Function(Transaction transaction) callback,
  ) => _sequelize.transaction(callback);

  @override
  Future<void> truncate({
    bool? cascade,
    bool? restartIdentity,
    bool? withoutForeignKeyChecks,
  }) => _sequelize.truncate(
    cascade: cascade,
    restartIdentity: restartIdentity,
    withoutForeignKeyChecks: withoutForeignKeyChecks,
  );
}

class _GlobalModelsRegistry {
  static final Map<Type, Model> _registry = {};

  static void set(Map<Type, Model> models) {
    _registry.addAll(models);
  }

  static Model? get(Type modelType) => _registry[modelType];
}

/// A module that exposes repositories for the specified entities, allowing you to inject them into your controllers and services.
class SequelizeFeatureModule extends Module {
  /// The list of entity types for which repositories should be exposed.
  final List<Type> _entities;

  /// Creates a SequelizeFeatureModule that exposes repositories for the specified entities.
  SequelizeFeatureModule(this._entities);

  @override
  Future<DynamicModule> registerAsync(ApplicationConfig config) async {
    final providers = <Provider>[];
    final exports = <Type>[];
    for (final entityType in _entities) {
      final repository = _GlobalModelsRegistry.get(entityType);
      if (repository != null) {
        providers.add(
          Provider.forValue(repository, asType: repository.runtimeType),
        );
        exports.add(repository.runtimeType);
      }
    }
    return DynamicModule(providers: providers, exports: exports);
  }
}
