import 'package:academy_manager/business_logic/cubit/group/group_cubit.dart';
import 'package:academy_manager/business_logic/cubit/instructor/instructor_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DropdownSearch extends StatelessWidget {
  String suggestionText;
  bool visibleMenu = false;

  DropdownSearch(
      {super.key, required this.suggestionText, required this.visibleMenu});

  @override
  Widget build(BuildContext context) {
    final instructorCubit = BlocProvider.of<InstructorCubit>(context);
    final groupCubit = BlocProvider.of<GroupCubit>(context);
    return BlocBuilder<InstructorCubit, InstructorState>(
      builder: (context, state) {
        instructorCubit.getInstructors();
        if (state is GetInstructorsSuccess) {
          instructorCubit.instructorFirebase.getSuggestionInstructor(suggestionText);
          return Visibility(
            visible: visibleMenu,
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.matchesInstructor!.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 5,
                  child: ListTile(
                    onTap: (){
                      groupCubit.groupFirebase.instructor.text="${state.matchesInstructor![index].firstName!} ${state.matchesInstructor![index].secondName!} ${state.matchesInstructor![index].thirdName!}";
                      groupCubit.groupFirebase.instructorId.text=state.matchesInstructor![index].uid!;
                    },
                    leading: GlobalText(
                      text:
                          "${state.matchesInstructor![index].firstName!} ${state.matchesInstructor![index].secondName!} ${state.matchesInstructor![index].thirdName!}",
                      color: ColorManager.primaryColor,
                      fontSize: SizeManager.size14,
                    ),
                    title: Column(
                      children: [
                        GlobalText(
                          text: state.matchesInstructor![index].phone!,
                          fontSize: SizeManager.size14,
                        ),
                        GlobalText(
                          text:AppString.idKey+": "+state
                              .matchesInstructor![index].nationalId!,
                          fontSize: SizeManager.size11,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        }
        return Container();
      },
    );
  }
}
