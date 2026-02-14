import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/group/group_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/not_found_data_widget.dart';
import 'package:academy_manager/presentation/admin/group/widgets/group_expansion_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GroupPage extends StatelessWidget {
  const GroupPage({super.key});

  @override
  Widget build(BuildContext context) {
final appCubit=BlocProvider.of<AppCubit>(context);
    return Scaffold(
      appBar: AppBar(
        title: GlobalRichText(text: AppString.groups,),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 18),
        child: BlocBuilder<GroupCubit, GroupState>(
          builder: (context, state) {
            BlocProvider.of<GroupCubit>(context).getAllGroupsOfCourse(courseModel: appCubit.courseModel!);
            if(state is GetAllGroupsSuccess) {
              return ListView.builder(
                itemCount: state.allGroups.length,
                itemBuilder: (context, index) =>
                    GroupExpansionTile(groupModel: state.allGroups[index], students: appCubit.courseModel!.studentCount,),
              );
            }
            return const NotFoundDataWidget(message: AppString.groupsNotFound,);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, NamedRoutes.addNewGroup);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
