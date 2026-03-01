import 'package:sequelize_orm/sequelize_orm.dart';

part 'users.model.g.dart';

@Table()
class User {
  @PrimaryKey()
  @AutoIncrement()
  DataType id = DataType.INTEGER;

  @NotNull()
  DataType username = DataType.STRING;

  @ColumnName('is_active')
  DataType isActive = DataType.BOOLEAN;

  static UserModel get model => UserModel();
}
