
import 'package:academy_manager/business_logic/cubit/instructor/instructor_cubit.dart';
import 'package:academy_manager/core/errors_message.dart';
import 'package:academy_manager/core/firebase_errors.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/success_message.dart';
import 'package:academy_manager/data/models/instructor_model.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  UserCredential? credential;

  /// sign up controller
  TextEditingController firstName = TextEditingController();
  TextEditingController secondName = TextEditingController();
  TextEditingController thirdName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController nationalId = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController rePassword = TextEditingController();
  TextEditingController phone = TextEditingController();

  clearSignup() {
    firstName.clear();
    secondName.clear();
    thirdName.clear();
    phone.clear();
    nationalId.clear();
    email.clear();
    password.clear();
    rePassword.clear();
  }

  adminData() {
    return InstructorModel(
      accountType: NamedRoutes.home,
      firstName: firstName.text,
      secondName: secondName.text,
      thirdName: thirdName.text,
      phone: phone.text,
      nationalId: nationalId.text,
      email: email.text.trim(),
      password: password.text.trim(),
      registrationDate: DateTime.now(),
    );
  }

  instructorData() {
    return InstructorModel(
      accountType: NamedRoutes.instructorHome,
      firstName: firstName.text,
      secondName: secondName.text,
      thirdName: thirdName.text,
      phone: phone.text,
      nationalId: nationalId.text,
      email: email.text.trim(),
      password: password.text.trim(),
      registrationDate: DateTime.now(),
    );
  }


  /// login controller
  TextEditingController mail = TextEditingController();
  TextEditingController pass = TextEditingController();
Future<void> forgetPassword()async{
  emit(AuthLoading());
  try {
     await FirebaseAuth.instance.sendPasswordResetEmail(email: mail.text);
     emit(AuthSuccess(SuccessMessage.resetPasswordLinkSent));
  } on Exception catch (e) {
    emit(AuthFailure(ErrorMessage.userNotFound));
    mail.clear();
  }
}
  Future<void> createNewAccount(
      {required InstructorModel instructorModel}) async {
    emit(AuthLoading());
    try {
      credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: instructorModel.email,
        password: instructorModel.password,
      );
      await accountType(instructorModel.accountType);
      await userName("${instructorModel.firstName} ${instructorModel.secondName} ${instructorModel.thirdName}");
      await createNewUser(credential, instructorModel);
      clearSignup();
    } on FirebaseAuthException catch (e) {
      weakPassword(e.code);
      emailAlreadyExists(e.code);
      invalidEmail(e.code);
    }
  }

  Future<void> accountType(String type) async {
    if (credential!.user != null) {
      await credential!.user!.updatePhotoURL(type);
    }
  }
  Future<void> userName(String name) async {
    if (credential!.user != null) {
      await credential!.user!.updateDisplayName(name);
    }
  }

  Future<void> createNewUser(
      UserCredential? credential, InstructorModel instructorModel) async {
    if (credential != null) {
      instructorModel.uid = credential.user!.uid;
      await InstructorCubit().addInstructor(instructorModel: instructorModel);
      FirebaseAuth.instance.currentUser!.sendEmailVerification();
      emit(AuthSuccess(SuccessMessage.yourAccountIsReady));
    }
    return;
  }

  void weakPassword(String code) {
    if (code == FirebaseErrors.weakPassword) {
      emit(AuthFailure(ErrorMessage.thePasswordIsTooWeak));
      password.clear();
      rePassword.clear();
    }
    return;
  }

  void emailAlreadyExists(String code) {
    if (code == FirebaseErrors.emailAlreadyInUse) {
      emit(AuthFailure(ErrorMessage.theAccountAlreadyExists));
      email.clear();
      password.clear();
      rePassword.clear();
    }
    return;
  }

  void invalidEmail(String code) {
    if (code == FirebaseErrors.invalidEmail) {
      emit(AuthFailure(ErrorMessage.wrongPassword));
      email.clear();
      password.clear();
      rePassword.clear();
    }
    return;
  }

  Future<void> login() async {
    emit(AuthLoading());
    try {
      credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: mail.text.trim(), password: pass.text.trim());

      if(FirebaseAuth.instance.currentUser!.emailVerified){
        emit(AuthSuccess(SuccessMessage.welcome));
      }else{
        emit(AuthFailure(ErrorMessage.pleaseCheckYourEmailToVerifyIt));
      }
      clearLogin();
    } on FirebaseAuthException catch (e) {
      userNotFound(e.code);
      wrongPassword(e.code);
    }
  }

  clearLogin() {
    mail.clear();
    pass.clear();
  }

  void userNotFound(String code) {
    if (code == FirebaseErrors.userNotFound) {
      emit(AuthFailure(ErrorMessage.noUserFound));
      mail.clear();
      pass.clear();
    }
    return;
  }

  void wrongPassword(String code) {
    if (code == FirebaseErrors.wrongPassword) {
      emit(AuthFailure(ErrorMessage.wrongPassword));
      pass.clear();
    }
    return;
  }


  bool loginPassword=true;
  changeLoginPasswordVisibility(bool value){
    loginPassword= !loginPassword;
    emit(AuthInitial());
  }

  bool signUpPassword=true;
  changeSignUpPasswordVisibility(bool value){
    signUpPassword= !signUpPassword;
    emit(AuthInitial());
  }
}
