import 'package:academy_manager/core/app_data.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/data/models/parent_classes/activity_class.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GroupModel extends ActivityClass {
  String days;
  String? daysOfWeek;
  String instructor;
  String courseId;
  String instructorId;
  String period;
  String startTime;
  bool complete;
  int students;
  int tasks;
  int courseSession;

  GroupModel({
    super.id,
    required super.name,
    required this.courseSession,
    required this.days,
    this.daysOfWeek,
    required this.instructor,
    required this.period,
    required this.startTime,
    required super.startDate,
    required super.registrationDate,
    required super.signatureId,
    required super.signatureName,
    required this.courseId,
    required this.instructorId,
    required this.complete,
    required this.students,
    required this.tasks,
  });

  factory GroupModel.fromJson(Map<String, dynamic> json) {
    return GroupModel(
      courseSession: json[AppString.courseSessionKey],
      id: json[AppString.idKey],
      name: json[AppString.nameKey],
      days: List<String>.from((json[AppString.days] as String).split(","))
          .map((e) => e.replaceRange(0, null, listOfDays[int.parse(e) - 1]))
          .toString(),
      daysOfWeek: json[AppString.days],
      instructor: json[AppString.instructor],
      startDate: (json[AppString.startDateKey] as Timestamp).toDate(),
      instructorId: json[AppString.instructorId],
      courseId: json[AppString.courseId],
      registrationDate:
          (json[AppString.registrationDateKey] as Timestamp).toDate(),
      signatureName: json[AppString.signatureName],
      signatureId: json[AppString.signatureId],
      period: json[AppString.period],
      complete: json[AppString.complete],
      students: json[AppString.students],
      tasks: json[AppString.tasks],
      startTime: json[AppString.startTimeKey],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      AppString.courseSessionKey:courseSession,
      AppString.idKey: id,
      AppString.nameKey: name,
      AppString.days: days,
      AppString.instructor: instructor,
      AppString.startDateKey: startDate,
      AppString.instructorId: instructorId,
      AppString.registrationDateKey: registrationDate,
      AppString.courseId: courseId,
      AppString.signatureName: signatureName,
      AppString.signatureId: signatureId,
      AppString.period: period,
      AppString.students: students,
      AppString.tasks: tasks,
      AppString.complete: complete,
      AppString.startTimeKey: startTime,
    };
  }
}
