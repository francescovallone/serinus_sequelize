import 'package:sequelize_orm/sequelize_orm.dart';
import 'package:serinus/serinus.dart';
import 'package:serinus_sequelize/serinus_sequelize.dart';
import 'package:serinus_sequelize/users.model.dart';

class AppController extends Controller {

  AppController() : super('/') {
    on(Route.get('/create'), (context) async {
      final users = context.use<UserModel>();
      final newUser = await users.create(CreateUser(
        username: 'testuser',
        isActive: true,
      ));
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
  @override
  List<Module> get imports => [
        SequelizeModule.postgres(
          connection: SequelizeConnection.postgres(
            host: 'localhost',
            database: 'sequelize',
            user: 'sequelize',
            password: 'test1234'
          ),
          models: [User.model],
          debug: true,
          forceSync: true,
        ),
        SequelizeModule.features(entities: [UserModel])
      ];

  @override
  List<Controller> get controllers => [AppController()];
}

Future<void> main(List<String> arguments) async {
  final app = await serinus.createApplication(entrypoint: AppModule());
  await app.serve();
}
