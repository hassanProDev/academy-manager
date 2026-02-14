import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/group/group_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/regex_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/custom_textformfield.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/loading_progress.dart';
import 'package:academy_manager/data/remote/group_firebase.dart';
import 'package:academy_manager/presentation/admin/group/widgets/day_picker.dart';
import 'package:academy_manager/presentation/admin/group/widgets/dropdown_search.dart';
import 'package:academy_manager/utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class AddGroupPage extends StatelessWidget {
  final formKey=GlobalKey<FormState>();
  GroupFirebase groupFirebase=GroupFirebase();
  @override
  Widget build(BuildContext context) {
    final groupCubit = BlocProvider.of<GroupCubit>(context);
    return SafeArea(
      child: BlocListener<GroupCubit, GroupState>(
        listener: (context, state) {
          if(state is AddGroupFailure){
            showSnackBar(context, state.message);
          }
          if (state is AddGroupSuccess) {
            showSnackBar(context, state.message);
            Navigator.pop(context);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: GlobalRichText(text: AppString.addNewGroup),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(
              vertical: SizeManager.size18,
              horizontal: SizeManager.size14,
            ),
            child: BlocBuilder<GroupCubit, GroupState>(
              builder: (context, state) {
                if(state is AddGroupLoading){
                  return const LoadingProgress();
                }
                return SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 18.w,
                          width: 90.w,
                          child: DayPicker(onSelect: (v) {
                            groupFirebase.days.text = (v as List<String>).join(",");
                          }),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 60.w,
                              child: CustomTextFormField(
                                enabled: false,
                                text: AppString.startTime,
                                controller: groupFirebase.startTime,
                              ),
                            ),
                            CustomButton(
                              text: AppString.startTime,
                              width: 30.w,
                              onTap: () {
                                showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                ).then((value) {
                                  if (value == null) return;
                                  groupFirebase.startTime.text =
                                      value.format(context).toString();
                                });
                              },
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 60.w,
                              child: CustomTextFormField(
                                enabled: false,
                                text: AppString.startDate,
                                controller: groupFirebase.startDateText,
                              ),
                            ),
                            CustomButton(
                              text: AppString.startDate,
                              width: 30.w,
                              onTap: () {
                                showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime.now(),
                                  lastDate: DateTime.now().add(
                                    const Duration(days: 365),
                                  ),
                                ).then((value) {
                                  if (value == null) return;
                                  groupFirebase.startDate = value;
                                  groupFirebase.startDateText.text =
                                      "${value.day} - ${value.month} - ${value.year}";
                                });
                              },
                            ),
                          ],
                        ),
                        Focus(
                          onFocusChange: (value) {
                            groupCubit
                                .changeDropdownInstructorMenuVisibility(value);
                          },
                          child: CustomTextFormField(
                            text: AppString.instructor,
                            controller:
                                BlocProvider.of<GroupCubit>(context).groupFirebase.instructor,
                            iconData: groupCubit.dropdownInstructorMenuVisibility
                                ? Icons.arrow_drop_up
                                : Icons.arrow_drop_down,
                          ),
                        ),
                        DropdownSearch(
                          suggestionText: BlocProvider.of<GroupCubit>(context).groupFirebase
                              .instructor
                              .text,
                          visibleMenu:
                              groupCubit.dropdownInstructorMenuVisibility,
                        ),
                        CustomTextFormField(
                          text: "${AppString.session} ${AppString.duration}",
                          controller: BlocProvider.of<GroupCubit>(context).groupFirebase.period,
                          keyboardType: TextInputType.number,
                          regexCondition: RegexManager.countRegex,
                        ),
                        SizedBox(
                          height: 1.w,
                        ),
                        CustomButton(
                          text: AppString.add,
                          onTap: () async {
                            if(formKey.currentState!.validate()){
                              await groupCubit.addGroup(
                                groupModel: groupFirebase.groupData(
                                    BlocProvider.of<AppCubit>(context)
                                        .courseModel!),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
