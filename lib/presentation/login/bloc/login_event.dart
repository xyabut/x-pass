part of 'login_bloc.dart';

@immutable
sealed class LoginEvent {
  const LoginEvent();
}

final class LoginPIN extends LoginEvent {
  final String pin;
  const LoginPIN(this.pin);
}

final class LoginBiometric extends LoginEvent {
  const LoginBiometric();
}
