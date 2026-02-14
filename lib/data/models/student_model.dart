import 'dart:convert';

import 'package:academy_manager/core/app_data.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/data/models/parent_classes/person.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class StudentModel extends Person {
  int attendanceCount;
  num paid;
  num price;
  int tasks;
  int sessions;
  String groupId;
  String instructorId;
  String days;
  String courseName;
  String? daysOfWeek;
  String? confirmedTasks;
  DateTime startDate;
  DateTime? lastAttendanceDate;
  int courseSession;
  List<AttendanceStudentModel> attendanceData;

  StudentModel({
    required this.attendanceData,
    super.id,
    required this.courseSession,
    required super.firstName,
    required super.secondName,
    required super.thirdName,
    required super.phone,
    required super.nationalId,
    required super.registrationDate,
    required super.signatureName,
    required super.signatureId,
    required this.attendanceCount,
    required this.sessions,
    required this.courseName,
    required this.startDate,
    required this.days,
    this.daysOfWeek,
    required this.paid,
    required this.price,
    required this.tasks,
    required this.groupId,
    required this.instructorId,
    this.lastAttendanceDate,
    required this.confirmedTasks,
  });

  StudentModel.fromJson(Map<String, dynamic> json)
      : this(
    courseSession: json[AppString.courseSessionKey],
          attendanceData: List<AttendanceStudentModel>.from(
              (jsonDecode(json[AppString.attendanceDataKey]))
                  .map((e) => AttendanceStudentModel.fromJson(e))),
          id: json[AppString.idKey],
          firstName: json[AppString.firstNameKey],
          secondName: json[AppString.secondNameKey],
          thirdName: json[AppString.thirdNameKey],
          phone: json[AppString.phone],
          nationalId: json[AppString.nationalIdKey],
          startDate: (json[AppString.startDate] as Timestamp).toDate(),
          days: List<String>.from((json[AppString.days] as String).split(","))
              .map((e) => e.replaceRange(0, null, listOfDays[int.parse(e) - 1]))
              .toString(),
          confirmedTasks: json[AppString.confirmedTask],
          daysOfWeek: json[AppString.days],
          sessions: json[AppString.sessions],
          paid: json[AppString.paid],
          price: json[AppString.priceKey],
          attendanceCount: json[AppString.attendanceCountKey],
          registrationDate:
              (json[AppString.registrationDateKey] as Timestamp).toDate(),
          tasks: json[AppString.tasks],
          groupId: json[AppString.groupId],
          signatureId: json[AppString.signatureId],
          signatureName: json[AppString.signatureName],
          instructorId: json[AppString.instructorId],
          courseName: json[AppString.course],
          lastAttendanceDate: json[AppString.lastAttendanceDate] == null
              ? json[AppString.lastAttendanceDate]
              : (json[AppString.lastAttendanceDate] as Timestamp).toDate(),
        );

  Map<String, dynamic> toJson() {
    return {
      AppString.courseSessionKey:courseSession,
      AppString.attendanceDataKey: jsonEncode(<List<Map<String, dynamic>>>[]),
      AppString.idKey: id,
      AppString.firstNameKey: firstName,
      AppString.secondNameKey: secondName,
      AppString.thirdNameKey: thirdName,
      AppString.phone: phone,
      AppString.startDate: startDate,
      AppString.days: days,
      AppString.paid: paid,
      AppString.priceKey: price,
      AppString.nationalIdKey: nationalId,
      AppString.attendanceCountKey: attendanceCount,
      AppString.registrationDateKey: registrationDate,
      AppString.tasks: tasks,
      AppString.groupId: groupId,
      AppString.sessions: sessions,
      AppString.signatureName: signatureName,
      AppString.signatureId: signatureId,
      AppString.instructorId: instructorId,
      AppString.course: courseName,
      AppString.confirmedTask: confirmedTasks,
    };
  }
}

class AttendanceStudentModel {
  DateTime registrationDate;
  int session;
  String signtureName;
  String signtureId;
  String day;

  AttendanceStudentModel(
      {required this.registrationDate,
      required this.session,
      required this.signtureName,
      required this.signtureId,
      required this.day});

  AttendanceStudentModel.fromJson(Map<String, dynamic> json)
      : this(
          registrationDate: DateTime.parse(json[AppString.registrationDateKey]),
          signtureName: json[AppString.signatureName],
          signtureId: json[AppString.signatureId],
          session: json[AppString.session],
          day: json[AppString.days],
        );

  Map<String, dynamic> toJson() {
    return {
      AppString.registrationDateKey: registrationDate.toString(),
      AppString.signatureName: signtureName,
      AppString.signatureId: signtureId,
      AppString.days: day,
      AppString.session: session,
    };
  }
}
