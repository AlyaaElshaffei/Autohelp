// import 'package:auto_help/cubit/textfieldstate.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class Textfieldcubit extends Cubit<Textfieldstate> {
//   Textfieldcubit() : super(TextFieldInitialState());

//   bool isMainChecked = false;
//   bool isTermsChecked = false;
//   bool get isLoginEnabled => isMainChecked;

//   void toggleMainCheckbox(bool value) {
//     isMainChecked = value;
//     emit(AuthCheckboxChanged());
//   }

//   void toggleTermsCheckbox(bool value) {
//     isTermsChecked = value;
//     emit(AuthCheckboxChanged());
//   }

//   void agreeTerms() {
//     isMainChecked = true;
//     isTermsChecked = true;
//     emit(AuthCheckboxChanged());
//   }

//   bool isPasswordObscure = true;

//   void togglePasswordVisibility() {
//     isPasswordObscure = !isPasswordObscure;
//     emit(TogglePasswordVisiablity());
//   }
// }
