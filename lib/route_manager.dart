import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/presentation/admin/course/add_course_page.dart';
import 'package:academy_manager/presentation/admin/course/update_course_page.dart';
import 'package:academy_manager/presentation/admin/group/add_group_page.dart';
import 'package:academy_manager/presentation/admin/group/group_page.dart';
import 'package:academy_manager/presentation/admin/group/update_group_page.dart';
import 'package:academy_manager/presentation/admin/home/home_layout.dart';
import 'package:academy_manager/presentation/admin/processes/confirmed_task_record.dart';
import 'package:academy_manager/presentation/admin/processes/student_attendance_page.dart';
import 'package:academy_manager/presentation/admin/processes/student_pay_page.dart';
import 'package:academy_manager/presentation/admin/processes/student_task_record_page.dart';
import 'package:academy_manager/presentation/admin/student/add_student_page.dart';
import 'package:academy_manager/presentation/admin/student/student_card_page.dart';
import 'package:academy_manager/presentation/admin/student/student_page.dart';
import 'package:academy_manager/presentation/admin/student/update_student_page.dart';
import 'package:academy_manager/presentation/admin/task/add_task_page.dart';
import 'package:academy_manager/presentation/admin/task/task_card_page.dart';
import 'package:academy_manager/presentation/admin/task/task_page.dart';
import 'package:academy_manager/presentation/admin/task/update_task_page.dart';
import 'package:academy_manager/presentation/registration/forget_passwod.dart';
import 'package:academy_manager/presentation/registration/login.dart';
import 'package:academy_manager/presentation/registration/sign_up.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'business_logic/cubit/app/app_cubit.dart';

class RouteManager {
  static Route<dynamic> onGenerate(RouteSettings settings) {
    switch (settings.name) {
      case NamedRoutes.home:
        return materialPageRoute(child: HomeLayout());
      case NamedRoutes.groupPage:
        return materialPageRoute(child: GroupPage());
      case NamedRoutes.loginPage:
        return materialPageRoute(child: LoginPage());
      case NamedRoutes.signUpPage:
        return materialPageRoute(child: SignupPage());
      case NamedRoutes.forgetPasswordPage:
        return materialPageRoute(child: ForgetPassword());
      case NamedRoutes.addNewCourse:
        return materialPageRoute(child: AddCoursePage());
      case NamedRoutes.updateCourse:
        return materialPageRoute(child: UpdateCoursePage());
      case NamedRoutes.addNewGroup:
        return materialPageRoute(child: AddGroupPage());
      case NamedRoutes.updateGroup:
        return materialPageRoute(child: UpdateGroupPage());
      case NamedRoutes.addNewStudent:
        return materialPageRoute(child: AddStudentPage());
      case NamedRoutes.updateStudent:
        return materialPageRoute(child: UpdateStudentPage());
      case NamedRoutes.studentCardPage:
        return materialPageRoute(child: StudentCardPage());
      case NamedRoutes.studentPage:
        return materialPageRoute(child: StudentPage());
      case NamedRoutes.studentPayPage:
        return materialPageRoute(child: StudentPayPage());
      case NamedRoutes.studentAttendancePage:
        return materialPageRoute(child: StudentAttedancePage());
      case NamedRoutes.addNewTaskPage:
        return materialPageRoute(child: AddTaskPage());
      case NamedRoutes.updateTaskPage:
        return materialPageRoute(child: UpdateTaskPage());
      case NamedRoutes.taskCardPage:
        return materialPageRoute(child: TaskCardPage());
      case NamedRoutes.studentTaskRecordPage:
        return materialPageRoute(child: StudentTaskRecord());
      case NamedRoutes.confirmedTaskRecord:
        return materialPageRoute(child: ConfirmedTaskRecord());
      case NamedRoutes.taskPage:
        return materialPageRoute(child: TaskPage());

      default:
        return materialPageRoute(child: DefaultPage());
    }
  }
}

materialPageRoute({required Widget child}) {
  return MaterialPageRoute(
    builder: (context) =>child
  );
}

class DefaultPage extends StatelessWidget {
  const DefaultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppCubit, AppState>(
      listener: (BuildContext context, state) {
        // final appCubit=BlocProvider.of<AppCubit>(context);
        //
        // if(state is AppSecAccess){
        //   Navigator.pushReplacementNamed(context, route);
        // }
        // if(state is AppSecNotAccess){
        //   Navigator.pushReplacementNamed(context, route);
        // }
      },
      child: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: GlobalText(
              text:
                  "Welcome to Academy Manager PLease Send the Whatsapp Message for the founder",
              fontSize: SizeManager.size18,
            ),
          ),
        ),
      ),
    );
  }
}
