import 'package:password_manager/data/data_sources/db/db_datasource.dart';
import 'package:password_manager/data/models/user_db.dart';
import 'package:password_manager/domain/entities/user_pass_entity.dart';
import 'package:password_manager/domain/repositories/user_pass_repository.dart';

class UserPassRepoImpl implements UserPassRepository {
  final DBDataSource _dbDataSource;

  UserPassRepoImpl(this._dbDataSource);

  @override
  List<String> getListCategory() {
    return _dbDataSource.getListCategory();
  }

  @override
  List<UserPassEntity> getListUserPassByCategory(String category) {
    List<UserPassEntity> listUserPassEntity = [];
    List<UserPassDB> resultListFromDB = _dbDataSource.getByCategory(category);
    for (var element in resultListFromDB) {
      listUserPassEntity.add(element.toEntity());
    }
    return listUserPassEntity;
  }
}
