
import 'package:password_manager/domain/entities/user_pass_entity.dart';
import 'package:realm/realm.dart';

part 'user_db.realm.dart';

@RealmModel()
class _UserPassDB {

  @PrimaryKey()
  late String id;

  late String username;

  late String password;

  late String type;

  late String category;

  late String createdAt;

}

extension UserModelExtension on UserPassDB {
  UserPassEntity toEntity() {
    return UserPassEntity(
      id: id,
      username: username,
      password: password,
      type: type,
      category: category,
      createdAt: createdAt
    );
  }

  static UserPassDB fromEntity(UserPassEntity user) {
    return UserPassDB(
      user.id,
      user.username,
      user.password,
      user.type,
      user.category,
      user.createdAt
    );
  }
}