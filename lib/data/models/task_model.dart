import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/data/models/parent_classes/activity_class.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel extends ActivityClass {
  final String task;
  final String groupId;
  final int taskNumber;

  TaskModel({
    super.id,
    required super.name,
    required this.task,
    required super.startDate,
    required super.signatureName,
    required super.signatureId,
    required this.groupId,
    required this.taskNumber,
  });

  TaskModel.fromJson(Map<String, dynamic> json)
      : this(
          id: json[AppString.idKey],
          name: json[AppString.nameKey],
          task: json[AppString.task],
          startDate: (json[AppString.startDateKey] as Timestamp).toDate(),
          groupId: json[AppString.groupId],
          signatureId: json[AppString.signatureId],
          signatureName: json[AppString.signatureName],
          taskNumber: json[AppString.taskNumber],
        );

  Map<String, dynamic> toJson() {
    return {
      AppString.idKey: id,
      AppString.task: task,
      AppString.nameKey: name,
      AppString.startDateKey: startDate,
      AppString.groupId: groupId,
      AppString.signatureName: signatureName,
      AppString.signatureId: signatureId,
      AppString.taskNumber: taskNumber,
    };
  }
}
