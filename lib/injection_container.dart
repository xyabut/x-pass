import 'package:get_it/get_it.dart';
import 'package:password_manager/data/data_sources/db/db_datasource.dart';
import 'package:password_manager/data/data_sources/db/db_datasource_impl.dart';
import 'package:password_manager/data/repositories_impl/user_pass_repo_impl.dart';
import 'package:password_manager/domain/repositories/user_pass_repository.dart';
import 'package:realm/realm.dart';

import 'core/config/database/db_config.dart';

class InjectionContainer {

  final sl = GetIt.asNewInstance();

  Future<void> init() async {



    LocalConfiguration realmDB = DbConfig().initConfig();
    sl.registerLazySingleton<DBDataSource>(() => DbDataSourceImpl(realmDB));

    sl.registerLazySingleton<UserPassRepository>(() => UserPassRepoImpl(sl()));


  }
}