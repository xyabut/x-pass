import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:local_auth/local_auth.dart';
import 'package:meta/meta.dart';
import 'package:local_auth_android/local_auth_android.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginPIN>((event, emit) {
      String _pin = event.pin;
      if (kDebugMode) {
        print(_pin);
      }


    });

    on<LoginBiometric>((event, emit) async {
      final LocalAuthentication localAuth = LocalAuthentication();

      bool isSupportedBioMetric = await localAuth.canCheckBiometrics;
      if (isSupportedBioMetric) {
        List<BiometricType> availableBiometrics = await localAuth
            .getAvailableBiometrics();
        if (availableBiometrics.isNotEmpty) {
          for (BiometricType type in availableBiometrics) {
            if (type == BiometricType.strong) {
              bool isAuthenticate = await localAuth.authenticate(
                localizedReason: "Tap finger to open lock",
                authMessages: [
                  AndroidAuthMessages(signInTitle: "X-Pass Login"),
                ],
                options: AuthenticationOptions(biometricOnly: true),
              );

              emit(isAuthenticate ? LoginSuccess() : LoginFailed());
            }
          }
        }
      }
    });
  }
}
