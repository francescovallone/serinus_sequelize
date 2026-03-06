import 'package:sequelize_orm/sequelize_orm.dart';
import 'package:serinus/serinus.dart';
import 'user.seeder.dart';
import 'package:serinus_sequelize/serinus_sequelize.dart';
import 'users.model.dart';

class AppController extends Controller {
  AppController() : super('/') {
    on(Route.get('/seed'), (context) async {
      final sequelize = context.use<Sequelize>();
      final users = context.use<UserModel>();

      await sequelize.sync(force: true, alter: true);

      await sequelize.seed(seeders: [UserSeeder()]);

      return await users.findAll();
    });

    // on(Route.get('/info'), (context) async {
    //   final sequelize = context.use<Sequelize>();
  
    //   return sequelize.models.map((e) => e.modelName).toList();
    // });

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

  AppModule();

  @override
  List<Module> get imports => [
    SequelizeModule.createInstance(
      connection: SequelizeConnection.postgres(
        host: 'postgres',
        database: 'postgres',
        user: 'postgres',
        password: 'password',
        port: 5432,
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
  final app = await serinus.createApplication(entrypoint: AppModule());
  await app.serve();
}
