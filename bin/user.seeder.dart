import 'package:sequelize_orm/sequelize_orm.dart';
import 'users.model.dart';

class UserSeeder extends SequelizeSeeding<CreateUser> {
  @override
  SeederCreateFn<CreateUser> get create => UserModel().create;

  @override
  List<CreateUser> get seedData => List.generate(
    10,
    (index) => CreateUser(username: 'testuser$index', isActive: true),
  );
}
