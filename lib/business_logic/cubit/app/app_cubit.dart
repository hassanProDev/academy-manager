import 'dart:convert';

import 'package:academy_manager/core/app_data.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/errors_message.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/success_message.dart';
import 'package:academy_manager/data/models/app_sec_model.dart';
import 'package:academy_manager/data/models/course_model.dart';
import 'package:academy_manager/data/models/group_model.dart';
import 'package:academy_manager/data/models/instructor_model.dart';
import 'package:academy_manager/data/models/student_model.dart';
import 'package:academy_manager/data/models/task_model.dart';
import 'package:academy_manager/data/remote/app_sec_firebase.dart';
import 'package:academy_manager/data/remote/student_firebase.dart';
import 'package:academy_manager/data/remote/task_firebase.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

// import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:simple_barcode_scanner/simple_barcode_scanner.dart';

part 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(AppInitial());

  TaskModel? taskModel;
  InstructorModel? instructorModel;
  CourseModel? courseModel;
  StudentModel? studentModel;
  GroupModel? groupModel;
  int selectedBottomNavIndex = 2;
  bool paid = false;
  StudentFirebase studentFirebase = StudentFirebase();
  TaskFirebase taskFirebase = TaskFirebase();
  AppSecFirebase appSecFirebase=AppSecFirebase();

  selectedTask(TaskModel taskModel) {
    this.taskModel = taskModel;
    emit(AppInitial());
  }

  selectedInstructor(InstructorModel instructorModel) {
    this.instructorModel = instructorModel;
    emit(AppInitial());
  }

  selectedCourse(CourseModel courseModel) {
    this.courseModel = courseModel;
    emit(AppInitial());
  }

  selectedStudent(StudentModel studentModel) {
    this.studentModel = studentModel;
    emit(AppInitial());
  }

  selectedGroup(GroupModel groupModel) {
    this.groupModel = groupModel;
    emit(AppInitial());
  }

  changeSelectedBottomNavIndex(int index) {
    selectedBottomNavIndex = index;
    emit(AppInitial());
  }

  changePaidState(bool value) {
    paid = value;
    emit(AppInitial());
  }

  /// Student

  Future<void> studentPayQR(BuildContext context) async {
    String? barcodeScanRes;
    studentModel = null;

    try {
      barcodeScanRes = await SimpleBarcodeScanner.scanBarcode(
        context,
        barcodeAppBar: const BarcodeAppBar(
          appBarTitle: 'Test',
          centerTitle: false,
          enableBackButton: true,
        ),
        isShowFlashIcon: true,
        delayMillis: 2000,
        cameraFace: CameraFace.back,
      );
      if (barcodeScanRes == null || barcodeScanRes == '-1') return;
      studentModel = await studentFirebase.getStudent(
        id: jsonDecode(barcodeScanRes)[AppString.idKey],
      );
      // studentModel = await studentFirebase.getStudent(id: "k961koTY2znPUtJeod7y");
      if (studentModel != null) {
        emit(StudentPayQrSuccess(SuccessMessage.getStudentSuccess));
      } else {
        emit(StudentPayQrFailure(ErrorMessage.userNotFound));
      }
    } on PlatformException {
      emit(StudentPayQrFailure(ErrorMessage.barcodeScanErrorRes));
    } catch (e) {
      emit(StudentPayQrFailure(e.toString()));
    }
  }

  Future<void> fetchRoute(BuildContext context, String route) async {
    String? barcodeScanRes;
    barcodeScanRes = await SimpleBarcodeScanner.scanBarcode(
      context,
      barcodeAppBar: const BarcodeAppBar(
        appBarTitle: 'Test',
        centerTitle: false,
        enableBackButton: true,
      ),
      isShowFlashIcon: true,
      delayMillis: 2000,
      cameraFace: CameraFace.back,
    );
    if (barcodeScanRes == null || barcodeScanRes == '-1') return;
    String id = jsonDecode(barcodeScanRes)[AppString.idKey];
    switch (route + jsonDecode(barcodeScanRes)[AppString.type]) {
      case "updateStudent":
        return updateStudentQR(id);
      case "updateTask":
        return updateTaskQr(id);
      case "${AppString.confirm}Task":
        return taskQR(id);
      case "deleteTask":
        return deleteTask(id);
      case "deleteStudent":
        return deleteStudent(id);
      default:
        return;
    }
  }

  Future<void> studentAttendanceQR(BuildContext context) async {
    String? barcodeScanRes;
    studentModel = null;

    try {
      barcodeScanRes = await SimpleBarcodeScanner.scanBarcode(
        context,
        barcodeAppBar: const BarcodeAppBar(
          appBarTitle: 'Test',
          centerTitle: false,
          enableBackButton: true,
        ),
        isShowFlashIcon: true,
        delayMillis: 2000,
        cameraFace: CameraFace.back,
      );
      if (barcodeScanRes == null || barcodeScanRes == '-1') return;
      studentModel = await studentFirebase.getStudent(
        id: jsonDecode(barcodeScanRes)[AppString.idKey],
      );
      // studentModel = await studentFirebase.getStudent(id: "k961koTY2znPUtJeod7y");
      if (studentModel != null) {
        emit(StudentAttendanceQrSuccess(SuccessMessage.getStudentSuccess));
      } else {
        emit(StudentAttendanceQrFailure(ErrorMessage.userNotFound));
      }
    } on PlatformException {
      emit(StudentAttendanceQrFailure(ErrorMessage.barcodeScanErrorRes));
    } catch (e) {
      emit(StudentAttendanceQrFailure(e.toString()));
    }
  }

  Future<void> studentTaskQR(BuildContext context) async {
    String? barcodeScanRes;
    studentModel = null;
    try {
      barcodeScanRes = await SimpleBarcodeScanner.scanBarcode(
        context,
        barcodeAppBar: const BarcodeAppBar(
          appBarTitle: 'Test',
          centerTitle: false,
          enableBackButton: true,
        ),
        isShowFlashIcon: true,
        delayMillis: 2000,
        cameraFace: CameraFace.back,
      );
      if (barcodeScanRes == null || barcodeScanRes == '-1') return;
      studentModel = await studentFirebase.getStudent(
        id: jsonDecode(barcodeScanRes)[AppString.idKey],
      );
      // studentModel = await studentFirebase.getStudent(id: "k961koTY2znPUtJeod7y");
      if (studentModel != null) {
        emit(StudentTaskQrSuccess(SuccessMessage.getStudentSuccess));
      } else {
        emit(StudentTaskQrFailure(ErrorMessage.userNotFound));
      }
    } on PlatformException {
      emit(StudentTaskQrFailure(ErrorMessage.barcodeScanErrorRes));
    } catch (e) {
      emit(StudentTaskQrFailure(e.toString()));
    }
  }

  Future<void> updateStudentQR(String id) async {
    studentModel = null;
    try {
      studentModel = await studentFirebase.getStudent(id: id);
      // studentModel = await studentFirebase.getStudent(id: "k961koTY2znPUtJeod7y");
      if (studentModel != null) {
        emit(UpdateStudentQrSuccess(SuccessMessage.getStudentSuccess));
      } else {
        emit(UpdateStudentQrFailure(ErrorMessage.userNotFound));
      }
    } on PlatformException {
      emit(UpdateStudentQrFailure(ErrorMessage.barcodeScanErrorRes));
    } catch (e) {
      emit(UpdateStudentQrFailure(e.toString()));
    }
  }

  Future<void> taskQR(String id) async {
    taskModel = null;
    try {
      taskModel = await taskFirebase.getTask(id: id);
      // studentModel = await studentFirebase.getStudent(id: "k961koTY2znPUtJeod7y");
      if (taskModel != null) {
        emit(TaskQrSuccess(SuccessMessage.getTaskSuccess));
      } else {
        emit(TaskQrFailure(ErrorMessage.taskNotFound));
      }
    } on PlatformException {
      emit(TaskQrFailure(ErrorMessage.barcodeScanErrorRes));
    } catch (e) {
      emit(TaskQrFailure(e.toString()));
    }
  }

  Future<void> updateTaskQr(String id) async {
    taskModel = null;
    try {
      taskModel = await taskFirebase.getTask(id: id);
      // studentModel = await studentFirebase.getStudent(id: "k961koTY2znPUtJeod7y");
      if (taskModel != null) {
        emit(UpdateTaskQrSuccess(SuccessMessage.getTaskSuccess));
      } else {
        emit(UpdateTaskQrFailure(ErrorMessage.taskNotFound));
      }
    } on PlatformException {
      emit(UpdateTaskQrFailure(ErrorMessage.barcodeScanErrorRes));
    } catch (e) {
      emit(UpdateTaskQrFailure(e.toString()));
    }
  }

  Future<void> studentPay({required String id, required double paid}) async {
    emit(StudentPayLoading());
    try {
      await studentFirebase.updateStudent(
        studentJson: {
          AppString.idKey: id,
          AppString.paid: paid + studentModel!.paid,
        },
      );
      emit(StudentPaySuccess(SuccessMessage.paySuccess));
    } catch (e) {
      emit(StudentPayFailure(ErrorMessage.payFailure));
    }
  }

  void addStudentAttendance() {
    studentAttendanceData.clear();
    for (var element in studentModel!.attendanceData) {
      studentAttendanceData.add(element.toJson());
    }
    studentAttendanceData.add(
      AttendanceStudentModel(
        registrationDate: DateTime.now(),
        session: 5,
        signtureName: FirebaseAuth.instance.currentUser!.displayName!,
        signtureId: FirebaseAuth.instance.currentUser!.uid,
        day: listOfDays[DateTime.now().weekday - 1],
      ).toJson(),
    );
  }

  Future<void> studentAttendance() async {
    emit(StudentAttendanceLoading());
    try {
      addStudentAttendance();
      await studentFirebase.updateStudent(
        studentJson: {
          AppString.idKey: studentModel!.id,
          AppString.attendanceCountKey: 1 + studentModel!.attendanceCount,
          AppString.lastAttendanceDate: DateTime.now(),
          AppString.attendanceDataKey: jsonEncode(studentAttendanceData),
        },
      );
      emit(StudentAttendanceSuccess(SuccessMessage.attendanceSuccess));
    } catch (e) {
      emit(StudentAttendanceFailure(ErrorMessage.attendanceFailure));
    }
  }

  Future<void> studentTaskRecord() async {
    emit(StudentTaskRecordLoading());
    try {
      await studentFirebase.updateStudent(
        studentJson: {
          AppString.idKey: studentModel!.id,
          AppString.confirmedTask: studentModel!.confirmedTasks == ""
              ? taskModel!.id
              : "${studentModel!.confirmedTasks},${taskModel!.id}",
          AppString.tasks: studentModel!.tasks + 1,
        },
      );
      emit(StudentAttendanceSuccess(SuccessMessage.paySuccess));
    } catch (e) {
      emit(StudentAttendanceFailure(ErrorMessage.payFailure));
    }
  }

  Future<void> deleteTask(String id) async {
    taskFirebase.taskRef.doc(id).delete();
  }

  Future<void> deleteStudent(String id) async {
    studentFirebase.studentRef.doc(id).delete();
  }


 void addDevice()async{
    print("i am running");
    emit(AppSecLoaded());
    try {
      await appSecFirebase.addDevice();
      bool access= appSecFirebase.access;
emit(AppSecAccess(access));
    } on Exception catch (e) {
      // TODO
emit(AppSecNotAccess(e.toString())) ;   }
  }
}
