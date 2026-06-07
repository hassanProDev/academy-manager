part of 'app_cubit.dart';

@immutable
abstract class AppState {}

class AppInitial extends AppState {}

/// Student

class StudentPayQrSuccess extends AppState {
  final String message;

  StudentPayQrSuccess(this.message);
}

class StudentPayQrFailure extends AppState {
  final String message;

  StudentPayQrFailure(this.message);
}

///
class StudentAttendanceQrSuccess extends AppState {
  final String message;

  StudentAttendanceQrSuccess(this.message);
}

class StudentAttendanceQrFailure extends AppState {
  final String message;

  StudentAttendanceQrFailure(this.message);
}

///

class StudentTaskQrSuccess extends AppState {
  final String message;

  StudentTaskQrSuccess(this.message);
}

class StudentTaskQrFailure extends AppState {
  final String message;

  StudentTaskQrFailure(this.message);
}

///

///

class UpdateStudentQrSuccess extends AppState {
  final String message;

  UpdateStudentQrSuccess(this.message);
}

class UpdateStudentQrFailure extends AppState {
  final String message;

  UpdateStudentQrFailure(this.message);
}

///

class TaskQrSuccess extends AppState {
  final String message;

  TaskQrSuccess(this.message);
}

class TaskQrFailure extends AppState {
  final String message;

  TaskQrFailure(this.message);
}

///
class UpdateTaskQrSuccess extends AppState {
  final String message;

  UpdateTaskQrSuccess(this.message);
}

class UpdateTaskQrFailure extends AppState {
  final String message;

  UpdateTaskQrFailure(this.message);
}

///
class StudentPayLoading extends AppState {}

class StudentPaySuccess extends AppState {
  final String message;

  StudentPaySuccess(this.message);
}

class StudentPayFailure extends AppState {
  final String message;

  StudentPayFailure(this.message);
}

///
class StudentAttendanceLoading extends AppState {}

class StudentAttendanceSuccess extends AppState {
  final String message;

  StudentAttendanceSuccess(this.message);
}

class StudentAttendanceFailure extends AppState {
  final String message;

  StudentAttendanceFailure(this.message);
}

///
class StudentTaskRecordLoading extends AppState {}

class StudentTaskRecordSuccess extends AppState {
  final String message;

  StudentTaskRecordSuccess(this.message);
}

class StudentTaskRecordFailure extends AppState {
  final String message;

  StudentTaskRecordFailure(this.message);
}

/// Instructor

class InstructorAttendanceQrSuccess extends AppState {
  final String message;

  InstructorAttendanceQrSuccess(this.message);
}

class InstructorAttendanceQrFailure extends AppState {
  final String message;

  InstructorAttendanceQrFailure(this.message);
}
class AppSecLoaded extends AppState{}
class AppSecAccess extends AppState {
bool access;
AppSecAccess(this.access);
}class AppSecNotAccess extends AppState {
String error;
AppSecNotAccess(this.error);
}
