part of 'task_cubit.dart';

@immutable
abstract class TaskState {}

class TaskInitial extends TaskState {}
class AddTaskLoading extends TaskState {}

class AddTaskSuccess extends TaskState {
  final String message;
  TaskModel taskModel;
  AddTaskSuccess(this.message,this.taskModel);
}

class AddTaskFailure extends TaskState {
  final String message;

  AddTaskFailure(this.message);
}

class GetTaskSuccess extends TaskState {
  final String message;
  TaskModel taskModel;
  GetTaskSuccess(this.message,this.taskModel);
}

class GetTaskFailure extends TaskState {
  final String message;

  GetTaskFailure(this.message);
}

class GetAllTasksSuccess extends TaskState {
  final String message;
  List<TaskModel> allTasks=[];
  GetAllTasksSuccess(this.message,this.allTasks);
}

class GetAllTasksFailure extends TaskState {
  final String message;

  GetAllTasksFailure(this.message);
}
class UpdateTaskLoading extends TaskState {}

class UpdateTaskSuccess extends TaskState {
  final String message;
  TaskModel taskModel;
  UpdateTaskSuccess(this.message,this.taskModel);
}

class UpdateTaskFailure extends TaskState {
  final String message;

  UpdateTaskFailure(this.message);
}

class DeleteTaskSuccess extends TaskState {
  final String message;

  DeleteTaskSuccess(this.message);
}

class DeleteTaskFailure extends TaskState {
  final String message;

  DeleteTaskFailure(this.message);
}
