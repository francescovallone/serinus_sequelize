import 'package:dotenv/dotenv.dart';
import 'package:sequelize_orm/sequelize_orm.dart';
import 'package:serinus/serinus.dart';
import 'package:serinus_sequelize/seeders/user.seeder.dart';
import 'package:serinus_sequelize/serinus_sequelize.dart';
import 'package:serinus_sequelize/models/users.model.dart';

class AppController extends Controller {
  AppController() : super('/') {
    on(Route.get('/seed'), (context) async {
      final sequelize = context.use<SequelizeModule>();
      final users = context.use<UserModel>();

      await sequelize.sync(force: true, alter: true);

      await sequelize.seed(seeders: [UserSeeder()]);

      return await users.findAll();
    });

    on(Route.get('/info'), (context) async {
      final sequelize = context.use<SequelizeModule>();

      return sequelize.models.map((e) => e.modelName).toList();
    });

    on(Route.get('/create'), (context) async {
      final users = context.use<UserModel>();
      final newUser = await users.create(
        CreateUser(username: 'testuser', isActive: true),
      );
      print(newUser);
      return newUser;
    });

    on(Route.get('/'), (context) async {
      final users = context.use<UserModel>();
      final allUsers = await users.findAll();
      print(allUsers);
      return allUsers;
    });
  }
}

class AppModule extends Module {
  final DotEnv env;

  AppModule({required this.env});

  @override
  List<Module> get imports => [
    SequelizeModule.createInstance(
      connection: SequelizeConnection.postgres(
        host: env['DB_HOST'] ?? '',
        database: env['DB_NAME'] ?? '',
        user: env['DB_USER'] ?? '',
        password: env['DB_PASSWORD'] ?? '',
        port: int.parse(env['DB_PORT'] ?? ''),
      ),
      models: [User.model],
      debug: true,
      logging: SqlFormatter.printFormatted,
    ),
    SequelizeModule.features(entities: [UserModel]),
  ];

  @override
  List<Controller> get controllers => [AppController()];
}

Future<void> main(List<String> arguments) async {
  var env = DotEnv()..load();

  final app = await serinus.createApplication(entrypoint: AppModule(env: env));
  await app.serve();
}
