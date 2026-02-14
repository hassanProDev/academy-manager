import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/presentation/admin/course/course_page.dart';
import 'package:academy_manager/presentation/admin/home/setting_page.dart';
import 'package:academy_manager/presentation/admin/home/widgets/custom_bottom_nav.dart';
import 'package:academy_manager/presentation/admin/processes/process_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeLayout extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<AppCubit, AppState>(
        builder: (context, state) {
          return Scaffold(
            body: [SettingPage(),ProcessPage(),CoursePage() ][BlocProvider.of<AppCubit>(context).selectedBottomNavIndex],

            bottomNavigationBar: CustomBottomNav(
              iconSize: SizeManager.size24,
              textSize: 200,
              selectedIndex: BlocProvider
                  .of<AppCubit>(context)
                  .selectedBottomNavIndex,
              onTapChanged: (index) {
                BlocProvider.of<AppCubit>(context).changeSelectedBottomNavIndex(
                    index);
              },
            ),
          );
        },
      ),
    );
  }
}
