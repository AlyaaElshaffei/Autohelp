import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Constants/fonts.dart';
import 'package:auto_help/componants/custom_buttom.dart';
import 'package:auto_help/cubit/auth_cubit.dart';
import 'package:auto_help/cubit/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();

    return Scaffold(
      appBar: AppBar(title: Text("Terms & Conditions")),

      body: BlocBuilder<AuthCubit, AuthStates>(
        builder: (context, state) {
          return Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      "🇬🇧 Terms of Use Welcome to Auto Help  By using this app, you agree to the following terms:\n1. Service  Auto Help connects users with service providers only. The app is not responsible for the quality or results of any service.\n2. Usage  You must be at least 18 years old.  You must provide accurate and truthful information.  Do not use the app for illegal or harmful purposes.\n3. Payments All payments are made electronically inside the app. Cash payments are not accepted.\n4. Responsibility  Any agreement or transaction between the user and the provider is their own responsibility. The app is not liable for any damage or loss resulting from the service.\n5. Privacy  User data is kept confidential and will only be shared when required by law.\n6. Updates  These terms may be updated at any time. Continued use means you accept the updated version.\n7. Support  For any questions or complaints, please contact us via the Contact Us page in the app.",
                      style: AppTextStyles.rtext_1base(context, color: n800),
                    ),
                  ),
                ),

                Row(
                  children: [
                    Checkbox(
                      value: cubit.isTermsChecked,
                      onChanged: (v) {
                        cubit.toggleTermsCheckbox(v ?? false);
                      },
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "I agree to your ",
                          style: AppTextStyles.rtext_1base(
                            context,
                            color: n300,
                          ),
                        ),
                        Text(
                          "Term and Conditions ",
                          style: AppTextStyles.rtext_1base(
                            context,
                            color: s500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 20),

                CustomButton(
                  text: Text(
                    "Back to SignUp Screen",
                    style: AppTextStyles.mtext_1lg(context, color: n500),
                  ),
                  onTap: () {
                    if (cubit.isTermsChecked) {
                      cubit.agreeTerms();
                      Navigator.pop(context);
                    }
                  },

                  color: p500,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
