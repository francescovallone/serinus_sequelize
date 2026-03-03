import 'package:sequelize_orm/sequelize_orm.dart';
import 'package:serinus/serinus.dart';

class SequelizeModule extends Module {

  final _sequelize = Sequelize();

  final SequelizeCoreOptions connection;

  final dynamic Function(String)? logging;

  final List<Model> models;

  final SequelizePoolOptions? pool;

  final bool debug;

  final bool normalizeJsonTypes;

  final bool forceSync;

  final bool forceAlterDuringSync;


  SequelizeModule._(
    this.connection, 
    this.models,{
    this.logging,
    this.pool,
    this.debug = false,
    this.normalizeJsonTypes = true,
    this.forceSync = false,
    this.forceAlterDuringSync = false,
  });

  factory SequelizeModule.postgres({
    required PostgresConnection connection,
    required List<Model> models,
    dynamic Function(String)? logging,
    SequelizePoolOptions? pool,
    bool debug = false,
    bool normalizeJsonTypes = true,
    bool forceSync = false,
    bool forceAlterDuringSync = false,
  }) {
    return SequelizeModule._(
      connection,
      models,
      logging: logging,
      pool: pool,
      debug: debug,
      normalizeJsonTypes: normalizeJsonTypes,
      forceSync: forceSync,
      forceAlterDuringSync: forceAlterDuringSync,
    );
  }

  factory SequelizeModule.mysql({
    required MysqlConnection connection,
    required List<Model> models,
    dynamic Function(String)? logging,
    SequelizePoolOptions? pool,
    bool debug = false,
    bool normalizeJsonTypes = true,
    bool forceSync = false,
    bool forceAlterDuringSync = false,
  }) {
    return SequelizeModule._(
      connection,
      models,
      logging: logging,
      pool: pool,
      debug: debug,
      normalizeJsonTypes: normalizeJsonTypes,
      forceSync: forceSync,
      forceAlterDuringSync: forceAlterDuringSync,
    );
  }

  factory SequelizeModule.sqlite({
    required SqliteConnection connection,
    required List<Model> models,
    dynamic Function(String)? logging,
    SequelizePoolOptions? pool,
    bool debug = false,
    bool normalizeJsonTypes = true,
    bool forceSync = false,
    bool forceAlterDuringSync = false,
  }) {
    return SequelizeModule._(
      connection,
      models,
      logging: logging,
      pool: pool,
      debug: debug,
      normalizeJsonTypes: normalizeJsonTypes,
      forceSync: forceSync,
      forceAlterDuringSync: forceAlterDuringSync,
    );
  }

  factory SequelizeModule.mssql({
    required MssqlConnection connection,
    required List<Model> models,
    dynamic Function(String)? logging,
    SequelizePoolOptions? pool,
    bool debug = false,
    bool normalizeJsonTypes = true,
    bool forceSync = false,
    bool forceAlterDuringSync = false,
  }) {
    return SequelizeModule._(
      connection,
      models,
      logging: logging,
      pool: pool,
      debug: debug,
      normalizeJsonTypes: normalizeJsonTypes,
      forceSync: forceSync,
      forceAlterDuringSync: forceAlterDuringSync,
    );
  }

  static SequelizeFeatureModule features({
    required List<Type> entities,
  }) {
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
    await ds.initialize(
      models: models,
    );

    await ds.sync(
      force: forceSync,
      alter: forceAlterDuringSync,
    );
    _GlobalModelsRegistry.set({
      for (var model in models) model.runtimeType: model,
    });
    return DynamicModule(providers: [], exports: []);
  }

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
