import 'package:password_manager/data/models/user_db.dart';

abstract class DBDataSource {
  UserPassDB? getById(String id);
  List<UserPassDB> getByCategory(String category);
  List<String> getListCategory();
  void insert(UserPassDB userPassDB);
  void update(UserPassDB userPassDB);
  bool delete(String id);
}