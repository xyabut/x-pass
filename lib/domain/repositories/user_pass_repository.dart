import 'package:password_manager/domain/entities/user_pass_entity.dart';

abstract class UserPassRepository {

  List<String> getListCategory();
  List<UserPassEntity> getListUserPassByCategory(String category);
}