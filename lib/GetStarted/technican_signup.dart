import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Constants/fonts.dart';
import 'package:auto_help/GetStarted/login_screen.dart';
import 'package:auto_help/GetStarted/technican%20_services.dart';

import 'package:auto_help/GetStarted/terms_screen.dart';
import 'package:auto_help/componants/custom_buttom.dart';
import 'package:auto_help/componants/custom_text_field.dart';
import 'package:auto_help/cubit/auth_cubit.dart';
import 'package:auto_help/cubit/auth_state.dart';
import 'package:auto_help/cubit/location/locationcubit.dart';
import 'package:auto_help/cubit/location/locationstate.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

// ignore: must_be_immutable
class TechnicanSignup extends StatelessWidget {
  TechnicanSignup({super.key, required this.type, required this.phone});
  final String type;
  final String phone;

  final emailController = TextEditingController();
  final passController = TextEditingController();
  final passController1 = TextEditingController();
  final locationController = TextEditingController();
  final nameController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  double lat = 0;
  double lon = 0;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    context.read<LocationCubit>().reset();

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
                    "Getting Started",
                    style: AppTextStyles.stext_1xl(context, color: n800),
                  ),
                  SizedBox(height: width * .02),

                  Text(
                    "Seems you are new here, Let’s set up your profile.",
                    style: AppTextStyles.rtext_1lg(context, color: n300),
                  ),

                  SizedBox(height: width * .1),

                  CustomTextField(
                    controller: nameController,
                    text: "name",
                    valid: (val) {
                      if (val == null || val.isEmpty) {
                        return "field id requied";
                      }

                      return null;
                    },
                    ob: false,
                    icon: null,
                  ),
                  SizedBox(height: width * .02),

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

                  BlocConsumer<LocationCubit, LocationState>(
                    listener: (BuildContext context, state) {
                      if (state is LocationSuccess) {
                        locationController.text = state.address;
                      } else if (state is LocationError) {
                        // عرض SnackBar عند وجود خطأ
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(state.message),
                              backgroundColor: Colors.red,
                              duration: Duration(seconds: 3),
                            ),
                          );
                        });
                        locationController.text = '';
                      }
                    },
                    builder: (BuildContext context, state) {
                      final locationcubit = context.read<LocationCubit>();
                      if (state is LocationSuccess) {
                        locationController.text = state.address;
                        final locationState = context
                            .read<LocationCubit>()
                            .state;

                        if (locationState is LocationSuccess) {
                          lat = locationState.latitude;
                          lon = locationState.longitude;
                        }
                      }

                      if (state is LocationError) {
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (locationController.text.isEmpty) {
                                  locationcubit.getCurrentLocation();
                                }
                              },
                              child: AbsorbPointer(
                                child: CustomTextField(
                                  controller: locationController,
                                  text: "Location",
                                  valid: (val) {
                                    if (val == null || val.isEmpty) {
                                      return " location is required ";
                                    }
                                    return null;
                                  },
                                  ob: false,
                                  icon: Icon(
                                    Icons.location_on_outlined,
                                    color: Colors.red,
                                    size: width * .06,
                                  ),
                                ),
                              ),
                            ),

                            if (state.errorType ==
                                    LocationErrorType
                                        .permissionPermanentlyDenied ||
                                state.errorType ==
                                    LocationErrorType.serviceDisabled)
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: ElevatedButton.icon(
                                  onPressed: () async {
                                    await Geolocator.openAppSettings();
                                  },
                                  icon: Icon(Icons.settings),
                                  label: Text('Open Location Setting'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.orange,
                                  ),
                                ),
                              ),
                          ],
                        );
                      }

                      return GestureDetector(
                        onTap: () {
                          if (locationController.text.isEmpty) {
                            locationcubit.getCurrentLocation();
                          }
                        },
                        child: AbsorbPointer(
                          child: CustomTextField(
                            controller: locationController,
                            text: "Location",
                            valid: (val) {
                              if (val == null || val.isEmpty) {
                                return " location is requird";
                              }
                              return null;
                            },
                            ob: false,
                            icon: state is LocationLoading
                                ? Transform.scale(
                                    scale: 0.35, // صغّري / كبّري زي ما تحبي
                                    child: CircularProgressIndicator(
                                      color: p500,
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                : Icon(
                                    Icons.location_on_outlined,
                                    color: n300,
                                    size: width * .06,
                                  ),
                          ),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: width * .02),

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

                  SizedBox(height: width * .02),

                  BlocBuilder<AuthCubit, AuthStates>(
                    builder: (context, state) {
                      final cubit = context.read<AuthCubit>();
                      return CustomTextField(
                        controller: passController1,
                        text: "confirm password",
                        valid: (val) {
                          if (val == null || val.isEmpty) {
                            return "Confirm password is required";
                          }
                          if (val != passController1.text) {
                            return "Passwords do not match";
                          }
                          return null;
                        },
                        ob: cubit.isPasswordObscure1,
                        icon: IconButton(
                          onPressed: cubit.togglePasswordVisibility1,
                          icon: Icon(
                            size: width * .06,
                            cubit.isPasswordObscure1
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: n300,
                          ),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: width * .04),
                  BlocBuilder<AuthCubit, AuthStates>(
                    builder: (context, state) {
                      final cubit = context.read<AuthCubit>();
                      return Row(
                        children: [
                          Checkbox(
                            value: cubit.isMainChecked,
                            onChanged: (v) {
                              if (v == true) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => TermsScreen(),
                                  ),
                                );
                              } else {
                                cubit.toggleMainCheckbox(false);
                              }
                            },
                            activeColor: p500,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => TermsScreen(),
                                ),
                              );
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "By creating an account, you agree to our",
                                  style: AppTextStyles.rtext_1base(
                                    context,
                                    color: n300,
                                  ),
                                ),
                                Text(
                                  "Terms & Conditions",
                                  style: AppTextStyles.rtext_1base(
                                    context,
                                    color: s500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  SizedBox(height: width * .02),

                  /// -------------------- SIGN UP BUTTON ---------------------
                  BlocConsumer<AuthCubit, AuthStates>(
                    builder: (context, state) {
                      final cubit = context.read<AuthCubit>();

                      return CustomButton(
                        text: state is AuthRegisterLoadingState
                            ? SizedBox(
                                width: width * .04,
                                height: width * .04,
                                child: CircularProgressIndicator(
                                  strokeWidth: 1,
                                  color: p500,
                                ),
                              )
                            : Text(
                                "Sign up",
                                style: AppTextStyles.mtext_1lg(
                                  context,
                                  color: n500,
                                ),
                              ),
                        onTap: state is AuthRegisterLoadingState
                            ? () {}
                            : () async {
                                if (formKey.currentState!.validate()) {
                                  cubit.register(
                                    name: nameController.text,
                                    email: emailController.text,
                                    password: passController.text,
                                    phone: phone,
                                    type: type,
                                    location: locationController.text,
                                  );
                                }
                              },
                        color: state is AuthRegisterLoadingState ? n300 : p500,
                      );
                    },
                    listener: (context, state) {
                      final cubit = context.read<AuthCubit>();
                      if (state is AuthErrorState) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(state.error)));
                      } else if (state is AuthSuccessState) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TechnicianServicesPage(
                              lat: lat,
                              lon: lon,
                              technicianId: cubit.uid,
                              phone: phone,
                              type: type,
                            ),
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Registration Successful!"),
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

                  BlocBuilder<AuthCubit, AuthStates>(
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
                        onTap: () => cubit.signInWithGoogle(userType: type),
                        color: n100,
                      );
                    },
                  ),

                  SizedBox(height: width * .02),

                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            LoginScreen(type: type, phone: phone),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account ? ",
                          style: AppTextStyles.rtext_1base(
                            context,
                            color: n300,
                          ),
                        ),
                        Text(
                          "Sign in",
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
