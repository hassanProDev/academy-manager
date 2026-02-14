import 'package:academy_manager/business_logic/cubit/auth/auth_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/regex_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/custom_textformfield.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/core/widget/loading_progress.dart';
import 'package:academy_manager/utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class SignupPage extends StatelessWidget {
  final formKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final authCubit = BlocProvider.of<AuthCubit>(context);
    return Scaffold(
      appBar: AppBar(
        title: GlobalRichText(text: AppString.trainingManager),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: SizeManager.size14, vertical: SizeManager.size24),
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if(state is AuthFailure){
              showSnackBar(context, state.message);
            }
            if (state is AuthSuccess) {
              showSnackBar(context, state.message);
              Navigator.pushReplacementNamed(
                context,
                NamedRoutes.loginPage,
              );
            }
          },
          builder: (context, state) {
            if (state is AuthLoading) {
              return const LoadingProgress();
            }
            return Form(
              key: formKey,
              child: SingleChildScrollView(
                physics:const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    SizedBox(
                      height: 5.h,
                    ),
                    CustomTextFormField(
                      text: AppString.firstName,
                      controller: BlocProvider.of<AuthCubit>(context).firstName,
                      regexCondition: RegexManager.stringRegex,
                    ),
                    CustomTextFormField(
                      text: AppString.secondName,
                      controller:
                          BlocProvider.of<AuthCubit>(context).secondName,
                      regexCondition: RegexManager.stringRegex,

                    ),
                    CustomTextFormField(
                      text: AppString.thirdName,
                      controller: BlocProvider.of<AuthCubit>(context).thirdName,
                      regexCondition: RegexManager.stringRegex,

                    ),
                    CustomTextFormField(
                      text: AppString.nationalId,
                      controller:
                          BlocProvider.of<AuthCubit>(context).nationalId,
                      regexCondition: RegexManager.nationalIdRegex,

                    ),
                    CustomTextFormField(
                      text: AppString.phone,
                      controller: BlocProvider.of<AuthCubit>(context).phone,
                      regexCondition: RegexManager.phoneRegex,

                    ),
                    CustomTextFormField(
                      text: AppString.email,
                      controller: BlocProvider.of<AuthCubit>(context).email,
                      regexCondition: RegexManager.emailRegex,
                    ),
                    CustomTextFormField(
                      text: AppString.password,
                      controller: BlocProvider.of<AuthCubit>(context).password,
                      isPassword: authCubit.signUpPassword,
                      iconData: authCubit.signUpPassword?Icons.visibility:Icons.visibility_off,
                      onClick: (){
                        authCubit.changeSignUpPasswordVisibility(!authCubit.signUpPassword);
                      },
                    ),
                    CustomTextFormField(
                      validator: (v){
                        if(authCubit.rePassword.text!=authCubit.password.text||v==null||v.isEmpty){
                          return AppString.checkYourPassword;
                        }
                      },
                      text: AppString.rePassword,
                      controller:
                          BlocProvider.of<AuthCubit>(context).rePassword,
                      isPassword: authCubit.signUpPassword,
                      iconData: authCubit.signUpPassword?Icons.visibility:Icons.visibility_off,
                      onClick: (){
                        authCubit.changeSignUpPasswordVisibility(!authCubit.signUpPassword);
                      },
                    ),
                    SizedBox(
                      height: 1.w,
                    ),
                    CustomButton(
                      text: AppString.signUp,
                      onTap: () async {
                            if(formKey.currentState!.validate()){
                          await BlocProvider.of<AuthCubit>(context)
                              .createNewAccount(
                            instructorModel:
                                BlocProvider.of<AuthCubit>(context).adminData(),
                          );
                        }
                      },
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                            context, NamedRoutes.loginPage);
                      },
                      child: GlobalText(
                        text: AppString.login,
                        fontSize: SizeManager.size14,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
