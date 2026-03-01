import 'package:sequelize_orm/sequelize_orm.dart';
import 'package:serinus_sequelize/users.model.dart';

int calculate() {
  return 6 * 7;
}

Future<void> test() async {
  final sequelize = Sequelize().createInstance(
    connection: SequelizeConnection.postgres(
      host: 'localhost',
      database: 'sequelize',
      user: 'sequelize',
      password: 'test1234'
    ),
    logging: (sql) => SqlFormatter.printFormatted(sql),
  );

 // Initialize with models
  await sequelize.initialize(
    models: [
      User.model,
    ],
  );

  // Create a new user
  final newUser = await User.model.create(CreateUser(
    username: 'john_doe',
    isActive: true,
  ));

  // Find the user
  final user = await User.model.findOne(
    where: (q) => q.username.equal('john_doe'),
  );

  print('Found user: ${user?.username}');

  // Find all users
  final allUsers = await User.model.findAll();
  print('Total users: ${allUsers.length}');

  // Close connection
  await sequelize.close();
    
}
