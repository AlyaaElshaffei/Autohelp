import 'package:auto_help/cubit/auth_state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthCubit extends Cubit<AuthStates> {
  AuthCubit() : super(AuthInitialState());
  String uid = "";
  // *************** Login Email/Password ***************
  Future<void> login(String email, String password) async {
    emit(AuthEmailLoginLoadingState());
    try {
      UserCredential userCred = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      uid = userCred.user!.uid;

      final snapshot = await FirebaseFirestore.instance
          .collection("customers")
          .doc(uid)
          .get();

      final userData = snapshot.data() ?? {};

      emit(AuthSuccessloginState(uid: uid, userData: userData));
    } catch (e) {
      emit(AuthErrorState(e.toString()));
    }
  }

  // *************** Register Email/Password ***************
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String type, // user / technician
    String? location,
  }) async {
    emit(AuthRegisterLoadingState());
    try {
      UserCredential userCred = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      uid = userCred.user!.uid;

      // 🔹 Save user data to Firestore بعد إنشاء الحساب مباشرة
      await saveUserData(
        uid: uid,
        name: name,
        email: email,
        phone: phone,
        type: type,
        location: location,
      );

      emit(AuthSuccessState(uid));
    } catch (e) {
      emit(AuthErrorState(e.toString()));
    }
  }

  // *************** Google Sign-In ***************
  Future<void> signInWithGoogle({required String userType}) async {
    try {
      emit(AuthGoogleLoadingState());

      final googleSignIn = GoogleSignIn();
      await googleSignIn.signOut();

      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        emit(AuthErrorState("Failed to sign in with Google"));
        return;
      }

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      UserCredential userCred = await FirebaseAuth.instance
          .signInWithCredential(credential);
      uid = userCred.user!.uid;

      // تحديد collection حسب نوع المستخدم
      String collectionName = userType.toLowerCase() == "technican"
          ? "technicians"
          : "customers";

      final doc = await FirebaseFirestore.instance
          .collection(collectionName)
          .doc(uid)
          .get();

      if (!doc.exists) {
        // أول مرة → حفظ بيانات
        await saveUserData(
          uid: uid,
          name: userCred.user?.displayName ?? "",
          email: userCred.user?.email ?? "",
          phone: "",
          type: userType,
          location: "",
        );
      }

      emit(
        AuthSuccessloginState(
          uid: uid,
          userData: doc.exists
              ? doc.data()!
              : {
                  "uid": uid,
                  "name": userCred.user?.displayName ?? "",
                  "email": userCred.user?.email ?? "",
                  "phone": "",
                  "type": userType,
                  "location": "",
                },
        ),
      );

      emit(AuthSuccessState(uid));
    } catch (e) {
      emit(AuthErrorState(e.toString()));
    }
  }

  // *************** Password Visibility ***************
  bool isPasswordObscure = true;
  void togglePasswordVisibility() {
    isPasswordObscure = !isPasswordObscure;
    emit(TogglePasswordVisiablity());
  }

  bool isPasswordObscure1 = true;
  void togglePasswordVisibility1() {
    isPasswordObscure1 = !isPasswordObscure1;
    emit(TogglePasswordVisiablityconfirm());
  }

  // *************** Terms Checkbox ***************
  bool isMainChecked = false;
  bool isTermsChecked = false;

  void toggleMainCheckbox(bool value) {
    isMainChecked = value;
    emit(AuthCheckboxChanged());
  }

  void toggleTermsCheckbox(bool value) {
    isTermsChecked = value;
    emit(AuthCheckboxChanged());
  }

  void agreeTerms() {
    isMainChecked = true;
    isTermsChecked = true;
    emit(AuthCheckboxChanged());
  }

  // *************** Save User Data to Firestore ***************
  Future<void> saveUserData({
    required String uid,
    required String name,
    required String email,
    required String phone,
    required String type,
    String? location,
  }) async {
    try {
      // اختر collection حسب النوع
      String collectionName = type.toLowerCase() == "technican"
          ? "technicians"
          : "customers";

      await FirebaseFirestore.instance.collection(collectionName).doc(uid).set({
        "uid": uid,
        "name": name,
        "email": email,
        "phone": phone,
        "type": type,
        "location": location ?? "",
        "created_at": FieldValue.serverTimestamp(),
      });

      emit(AuthSaveUserSuccessState());
    } catch (e) {
      emit(AuthErrorState(e.toString()));
    }
  }
}
