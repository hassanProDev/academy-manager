import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/data/models/group_model.dart';
import 'package:academy_manager/data/models/task_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class   TaskFirebase {
  final taskRef = FirebaseFirestore.instance
      .collection(AppString.tasks)
      .withConverter<TaskModel>(
        fromFirestore: (snapshot, _) => TaskModel.fromJson(snapshot.data()!),
        toFirestore: (taskModel, _) => taskModel.toJson(),
      );
  TextEditingController task = TextEditingController();
  TextEditingController subject = TextEditingController();

  taskData(GroupModel groupModel) {
    return TaskModel(
      name: subject.text,
      task: task.text,
      startDate: DateTime.now(),
      signatureName: FirebaseAuth.instance.currentUser!.displayName,
      signatureId: FirebaseAuth.instance.currentUser!.uid,
      groupId: groupModel.id!,
      taskNumber: groupModel.tasks + 1,
    );
  }
  updateTaskData(TaskModel taskModel) {
    return TaskModel(
      id: taskModel.id,
      name: subject.text==""?taskModel.name:subject.text,
      task: task.text==""?taskModel.task:task.text,
      startDate: DateTime.now(),
      signatureName: FirebaseAuth.instance.currentUser!.displayName,
      signatureId: FirebaseAuth.instance.currentUser!.uid,
      groupId: taskModel.groupId,
      taskNumber: taskModel.taskNumber,
    );
  }

  Future<void> addTask({required TaskModel taskModel}) async {
    final doc = taskRef.doc();
    taskModel.id = doc.id;
    await doc.set(taskModel);
  }

  Future<TaskModel?> getTask({required String id}) async {
    TaskModel? taskModel;
     await taskRef.doc(id).get().then((value) {
      taskModel = value.data();
    });
    return taskModel;
  }

  Stream<QuerySnapshot<TaskModel>> getAllTasks(
      {required GroupModel groupModel}) {
    return taskRef
        .where(AppString.groupId, isEqualTo: groupModel.id).orderBy(AppString.startDateKey)
        .snapshots();
  }

  Future<void> updateTask({required TaskModel taskModel}) async {
    await taskRef.doc(taskModel.id).update(taskModel.toJson());
  }

  Future<void> deleteTask({required TaskModel taskModel}) async {
    await taskRef.doc(taskModel.id).delete();
  }
}
