import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/auth/auth_cubit.dart';
import 'package:academy_manager/business_logic/cubit/course/course_cubit.dart';
import 'package:academy_manager/business_logic/cubit/group/group_cubit.dart';
import 'package:academy_manager/business_logic/cubit/instructor/instructor_cubit.dart';
import 'package:academy_manager/business_logic/cubit/student/student_cubit.dart';
import 'package:academy_manager/business_logic/cubit/task/task_cubit.dart';
import 'package:academy_manager/core/app_data.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/theme_manager.dart';
import 'package:academy_manager/data/remote/app_sec_firebase.dart';
import 'package:academy_manager/firebase_options.dart';
import 'package:academy_manager/route_manager.dart';
import 'package:academy_manager/utils/helper_methods.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await getDeviceId();
  print("my id : $androidId");
  // await AppSecFirebase().addDevice();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => CourseCubit()),
          BlocProvider(create: (context) => AuthCubit()),
          BlocProvider(create: (context) => AppCubit()..addDevice()),
          BlocProvider(create: (context) => GroupCubit()),
          BlocProvider(create: (context) => StudentCubit()),
          BlocProvider(create: (context) => InstructorCubit()),
          BlocProvider(create: (context) => TaskCubit()),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: AppString.trainingManager,
          initialRoute: NamedRoutes.loginPage,
          onGenerateRoute: RouteManager.onGenerate,
          theme: AppTheming().lightTheme,
        ),
      ),
    );
  }
}
