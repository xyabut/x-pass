import 'package:password_manager/data/data_sources/db/db_datasource.dart';
import 'package:password_manager/data/models/user_db.dart';
import 'package:realm/realm.dart';

class DbDataSourceImpl implements DBDataSource {

  Configuration _dbConfig;

  DbDataSourceImpl(this._dbConfig);

  late Realm _dbInstance;



  @override
  bool delete(String id) {

    UserPassDB? resultUserById = getById(id);

    _dbInstance = Realm(_dbConfig);
    bool isDeleted = false;

    if (resultUserById != null) {
      _dbInstance.delete(resultUserById);
      isDeleted = true;
    } else {
      isDeleted = false;
    }

    _dbInstance.close();
    return isDeleted;
  }

  @override
  List<UserPassDB> getByCategory(String category) {
    var resultQuery = _dbInstance.all<UserPassDB>().where((userPassDB) => userPassDB.category == category);
    return resultQuery.toList();
  }

  @override
  UserPassDB? getById(String id) {
    _dbInstance = Realm(_dbConfig);
    UserPassDB? resultUserById = _dbInstance.find<UserPassDB>(id);
    _dbInstance.close();
    return resultUserById;
  }

  @override
  List<String> getListCategory() {
    Set<String> setListCategory = {};
    _dbInstance = Realm(_dbConfig);
    var resultQuery = _dbInstance.all<UserPassDB>();
    for (var element in resultQuery) {
      setListCategory.add(element.category);
    }
    _dbInstance.close();
    return setListCategory.toList();
  }

  @override
  void insert(UserPassDB userPassDB) {
    _dbInstance = Realm(_dbConfig);
    _dbInstance.write(() {
      _dbInstance.add(userPassDB);
    },);
    _dbInstance.close();
  }

  @override
  void update(UserPassDB userPassDB) {
    _dbInstance = Realm(_dbConfig);
    _dbInstance.write(() => userPassDB);
    _dbInstance.close();
  }

}