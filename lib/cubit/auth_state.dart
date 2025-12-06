abstract class AuthStates {}

class AuthInitialState extends AuthStates {}

class AuthEmailLoginLoadingState extends AuthStates {}

class AuthRegisterLoadingState extends AuthStates {}

class AuthGoogleLoadingState extends AuthStates {}

class AuthSuccessState extends AuthStates {
  final String uid;
  AuthSuccessState(this.uid);
}

class AuthSuccessloginState extends AuthStates {
  final String uid;
  final Map<String, dynamic> userData;

  AuthSuccessloginState({required this.uid, required this.userData});
}

class AuthErrorState extends AuthStates {
  final String error;
  AuthErrorState(this.error);
}

class TogglePasswordVisiablity extends AuthStates {}

class TogglePasswordVisiablityconfirm extends AuthStates {}

class AuthCheckboxChanged extends AuthStates {}

class AuthSaveUserSuccessState extends AuthStates {}
