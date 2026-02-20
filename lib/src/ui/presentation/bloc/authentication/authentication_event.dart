part of 'authentication_bloc.dart';

@immutable
sealed class AuthenticationEvent {}

class LoginAnonymously extends AuthenticationEvent {}

class LogoutUser extends AuthenticationEvent {}
