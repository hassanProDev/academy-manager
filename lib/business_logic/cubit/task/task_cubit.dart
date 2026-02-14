import 'package:academy_manager/core/errors_message.dart';
import 'package:academy_manager/core/success_message.dart';
import 'package:academy_manager/data/models/group_model.dart';
import 'package:academy_manager/data/models/task_model.dart';
import 'package:academy_manager/data/remote/group_firebase.dart';
import 'package:academy_manager/data/remote/task_firebase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskInitial());

  TaskFirebase taskFirebase = TaskFirebase();
  GroupFirebase groupFirebase = GroupFirebase();

  Future<void> addTask({required TaskModel taskModel}) async {
    emit(AddTaskLoading());
    try {
      await taskFirebase.addTask(taskModel: taskModel);
      await groupFirebase.updateGroupTasks(
          tasks: taskModel.taskNumber, groupId: taskModel.groupId);
      emit(AddTaskSuccess(SuccessMessage.addTaskSuccess, taskModel));
    } on Exception catch (e) {
      emit(AddTaskFailure(ErrorMessage.addTaskFailure));
    }
  }

  void getAllTasks({required GroupModel groupModel}) {
    List<TaskModel> allTasks = [];
    try {
      taskFirebase.getAllTasks(groupModel: groupModel).listen((event) {
        allTasks = event.docs.map((e) => e.data()).toList();

        emit(GetAllTasksSuccess(SuccessMessage.getAllTasksSuccess, allTasks));
      });
    } on Exception catch (e) {
      emit(GetAllTasksFailure(ErrorMessage.getAllTasksFailure));
    }
  }

  Future<void> getTask({required String id}) async {
    try {
      TaskModel? taskModel = await taskFirebase.getTask(id: id);
      emit(GetTaskSuccess(SuccessMessage.getTaskSuccess, taskModel!));
    } on Exception catch (e) {
      emit(GetAllTasksFailure(ErrorMessage.getTaskFailure));
    }
  }

  Future<void> updateTask({required TaskModel taskModel}) async {
    emit(UpdateTaskLoading());
    try {
      await taskFirebase.updateTask(taskModel: taskModel);
      emit(UpdateTaskSuccess(SuccessMessage.updateTaskSuccess,taskModel));
    } catch (e) {
      emit(UpdateTaskFailure(ErrorMessage.updateTaskFailure));
    }
  }

  Future<void> deleteTask(
      {required TaskModel taskModel, required int groupTasks}) async {
    try {
      await taskFirebase.deleteTask(taskModel: taskModel);
      await groupFirebase.updateGroupTasks(
          tasks: groupTasks, groupId: taskModel.groupId);
      emit(DeleteTaskSuccess(SuccessMessage.deleteTaskSuccess));
    } on Exception catch (e) {
      emit(DeleteTaskFailure(ErrorMessage.deleteTaskFailure));
    }
  }
}
