import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Constants/fonts.dart';
import 'package:auto_help/GetStarted/send_otp_screen.dart';
import 'package:auto_help/GetStarted/sign_up_screen.dart';
import 'package:auto_help/GetStarted/technican_signup.dart';
import 'package:auto_help/Screens/Home_screen%20.dart';
import 'package:auto_help/componants/custom_buttom.dart';
import 'package:auto_help/componants/custom_text_field.dart';
import 'package:auto_help/cubit/auth_cubit.dart';
import 'package:auto_help/cubit/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key, required this.type, required this.phone});
  final String type;
  final String phone;

  final emailController = TextEditingController();
  final passController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: width * .1,
        leading: IconButton(
          padding: EdgeInsets.symmetric(vertical: width * .03),
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_rounded, color: n800),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.06),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: width * .1),
                  Text(
                    "Welcome Back",
                    style: AppTextStyles.stext_1xl(context, color: n800),
                  ),
                  SizedBox(height: width * .03),
                  Text(
                    "Welcome back, you’ve been missed!",
                    style: AppTextStyles.rtext_1lg(context, color: n300),
                  ),
                  SizedBox(height: width * .1),
                  CustomTextField(
                    controller: emailController,
                    text: "email",
                    valid: (val) {
                      if (val == null || val.isEmpty) {
                        return "Email is required";
                      }
                      final emailValid = RegExp(
                        r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$",
                      );
                      if (!emailValid.hasMatch(val)) {
                        return "Enter a valid email";
                      }
                      return null;
                    },
                    ob: false,
                    icon: null,
                  ),
                  SizedBox(height: width * .02),

                  // password
                  BlocBuilder<AuthCubit, AuthStates>(
                    builder: (context, state) {
                      final cubit = context.read<AuthCubit>();
                      return CustomTextField(
                        controller: passController,
                        text: "password",
                        valid: (val) {
                          if (val == null || val.isEmpty) {
                            return "Password is required";
                          }
                          if (val.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return null;
                        },
                        ob: cubit.isPasswordObscure,
                        icon: IconButton(
                          onPressed: cubit.togglePasswordVisibility,
                          icon: Icon(
                            size: width * .06,
                            cubit.isPasswordObscure
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: n300,
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: width * .04),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              SendOtp(type: type, phone: phone),
                        ),
                      ),
                      child: Text(
                        "Forget Password ?",
                        style: AppTextStyles.rtext_1base(context, color: s500),
                      ),
                    ),
                  ),
                  SizedBox(height: width * .1),

                  BlocConsumer<AuthCubit, AuthStates>(
                    builder: (context, state) {
                      final cubit = context.read<AuthCubit>();

                      return CustomButton(
                        text: state is AuthEmailLoginLoadingState
                            ? SizedBox(
                                width: width * .04,
                                height: width * .04,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: p500,
                                ),
                              )
                            : Text(
                                "Sign in",
                                style: AppTextStyles.mtext_1lg(
                                  context,
                                  color: n500,
                                ),
                              ),
                        onTap: state is AuthEmailLoginLoadingState
                            ? () {}
                            : () {
                                if (formKey.currentState!.validate()) {
                                  cubit.login(
                                    emailController.text,
                                    passController.text,
                                  );
                                }
                              },
                        color: state is AuthEmailLoginLoadingState
                            ? n300
                            : p500,
                      );
                    },
                    listener: (context, state) {
                      if (state is AuthErrorState) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(state.error)));
                      } else if (state is AuthSuccessloginState) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => HomeScreen(type: type),
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: p500,
                            content: Text("Login Successful!"),
                          ),
                        );
                      }
                    },
                  ),

                  SizedBox(height: width * .02),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      "Or",
                      style: AppTextStyles.rtext_1xl(context, color: n300),
                    ),
                  ),
                  SizedBox(height: width * .02),

                  BlocConsumer<AuthCubit, AuthStates>(
                    builder: (context, state) {
                      final cubit = context.read<AuthCubit>();

                      if (state is AuthGoogleLoadingState) {
                        return CustomButtonWithImage(
                          text: SizedBox(
                            width: width * .04,
                            height: width * .04,
                            child: CircularProgressIndicator(strokeWidth: 1),
                          ),
                          onTap: () {},
                          color: n100,
                        );
                      }

                      return CustomButtonWithImage(
                        text: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/png_images/Logo Google.png"),
                            SizedBox(width: width * 0.03),
                            Text(
                              "Continue with Google",
                              style: AppTextStyles.mtext_1lg(
                                context,
                                color: n500,
                              ),
                            ),
                          ],
                        ),
                        onTap: () {
                          cubit.signInWithGoogle(userType: type);
                          // if (state is AuthSuccessState) {
                          //   Navigator.push(
                          //     context,
                          //     MaterialPageRoute(
                          //       builder: (context) => HomeScreen(),
                          //     ),
                          //   );
                          // }
                        },
                        color: n100,
                      );
                    },
                    listener: (BuildContext context, AuthStates state) {
                      if (state is AuthErrorState) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(state.error)));
                      } else if (state is AuthSuccessloginState) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => HomeScreen(type: type),
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: p500,
                            content: Text("Login Successful!"),
                          ),
                        );
                      } else if (state is AuthSuccessState ||
                          state is AuthSuccessloginState) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => HomeScreen(type: type),
                          ),
                        );
                      }
                    },
                  ),

                  SizedBox(height: width * .02),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => type == "Technican"
                            ? TechnicanSignup(type: type, phone: phone)
                            : SignUpScreen(type: "Customer", phone: phone),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have account ? ",
                          style: AppTextStyles.rtext_1base(
                            context,
                            color: n300,
                          ),
                        ),
                        Text(
                          "Sign Up",
                          style: AppTextStyles.rtext_1base(
                            context,
                            color: s500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: width * .099),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
