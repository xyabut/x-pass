import 'package:password_manager/data/models/user_db.dart';
import 'package:realm/realm.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:convert/convert.dart';

class DbConfig {

    LocalConfiguration initConfig () {
      String key = dotenv.env['KEY']!;
      List<int> byteKey = hex.decode(key);
      var config = Configuration.local([UserPassDB.schema], schemaVersion: 0, encryptionKey: byteKey);
      return config;
    }
}