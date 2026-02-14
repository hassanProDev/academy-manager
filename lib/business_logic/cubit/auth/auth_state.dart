part of 'auth_cubit.dart';

@immutable
abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthSuccess extends AuthState {
  final String message;
  final InstructorModel? instructorModel;

  AuthSuccess(this.message, { this.instructorModel});
}

class AuthFailure extends AuthState {
  final String message;

  AuthFailure(this.message);
}

class AuthLoading extends AuthState {}
