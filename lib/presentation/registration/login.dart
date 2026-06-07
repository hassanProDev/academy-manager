import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/auth/auth_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/regex_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/custom_textformfield.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/core/widget/loading_progress.dart';
import 'package:academy_manager/utils/snackbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class LoginPage extends StatelessWidget {
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final authCubit = BlocProvider.of<AuthCubit>(context);
    return Scaffold(
      appBar: AppBar(title: GlobalRichText(text: AppString.trainingManager)),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeManager.size14,
          vertical: SizeManager.size24,
        ),
        child: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthFailure) {
              showSnackBar(context, state.message);
            }
            if (state is AuthSuccess) {
              showSnackBar(context, state.message);
              Navigator.pushReplacementNamed(
                context,
                FirebaseAuth.instance.currentUser!.photoURL!,
              );
            }
          },
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  if (state is AuthLoading) {
                    return const LoadingProgress();
                  }
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 20.h),
                      CustomTextFormField(
                        text: AppString.email,
                        controller: authCubit.mail,
                        regexCondition: RegexManager.emailRegex,
                      ),
                      SizedBox(height: 1.w),
                      CustomTextFormField(
                        isPassword: authCubit.loginPassword,
                        text: AppString.password,
                        controller: authCubit.pass,
                        iconData: authCubit.loginPassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                        onClick: () {
                          authCubit.changeLoginPasswordVisibility(
                            !authCubit.loginPassword,
                          );
                        },
                      ),
                      SizedBox(height: 1.w),
                      Container(
                        alignment: Alignment.centerRight,
                        child: InkWell(
                          child: GlobalText(
                            text: AppString.forgetPassword,
                            color: ColorManager.blackColor,
                            fontSize:SizeManager.size14 ,
                          ),
                          onTap: () {
                            Navigator.pushReplacementNamed(
                              context,
                              NamedRoutes.forgetPasswordPage,
                            );
                            authCubit.mail.clear();
                          },
                        ),
                      ),
                      SizedBox(height: 1.w),
                      CustomButton(
                        text: AppString.login,
                        fontSize: SizeManager.size16,
                        onTap: () async {
                          if (formKey.currentState!.validate()) {
                            await authCubit.login();
                          }
                        },
                      ),
                      SizedBox(height: 1.w),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(
                            context,
                            NamedRoutes.signUpPage,
                          );
                        },
                        child: GlobalText(
                          text: AppString.signUp,
                          fontSize: SizeManager.size14,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
