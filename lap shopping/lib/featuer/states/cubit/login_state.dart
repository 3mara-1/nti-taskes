part of 'login_cubit.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}
final class LoginSuccess extends LoginState {
  final Map<String, dynamic > data;
  LoginSuccess(this.data);
}
final class Logined extends LoginState {}
final class Register extends LoginState {
  final Map<String, dynamic > data;
  Register(this.data);
}

