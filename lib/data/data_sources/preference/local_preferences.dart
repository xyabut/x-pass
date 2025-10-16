import 'package:password_manager/core/constant.dart';
import 'package:password_manager/core/utils/pref_helper.dart';

class LocalPreferences {

  Future<bool> isPINSetup() async {
    return await PrefHelper().getBoolean(Constant.isPINSetup);
  }

  Future<String> getPINLogin() async {
    return await PrefHelper().getString(Constant.pin);
  }

  Future<void> setPINLogin(String pin) async {
    await PrefHelper().setString(Constant.pin, pin);
  }
}