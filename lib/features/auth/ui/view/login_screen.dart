import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:tasky_app/core/constants/colors_constants.dart';
import 'package:tasky_app/core/utils/app_dialog.dart';
import 'package:tasky_app/core/widgets/custom_elevated_button.dart';
import 'package:tasky_app/core/widgets/text_form_field_helper.dart';
import 'package:tasky_app/core/widgets/validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tasky_app/features/auth/ui/widgets/custom_rich_text.dart';
import '../../../home/ui/view/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static String routeName = 'LoginScreen';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    email.dispose();
    password.dispose();
  }

  Future<void> login(String email, String password) async {
    //AppDialog.showLoadingDialog(context);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        log('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        log('Wrong password provided for that user.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 90),
          child: Form(
            key: loginFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: AlignmentGeometry.center,
                  child: Image.asset('assets/images/taskyLoginLogoImage.png'),
                ),
                SizedBox(height: 35),
                RichText(
                  text: TextSpan(
                    text: 'Log',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: ColorsConstants.primaryPurpleColor,
                    ),
                    children: [
                      TextSpan(
                        text: 'in to your account',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          color: ColorsConstants.primaryBlackColor,
                        ),
                      ),
                    ],
                  ),
                ),
                // Text(
                //   'Login to your Account',

                // ),
                SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text(
                    'Email',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff24252C),
                    ),
                  ),
                ),
                TextFormFieldHelper(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  hint: 'Enter your email',
                  validator: Validator.validateEmail,
                  borderRadius: BorderRadius.circular(10),
                  suffixWidget: Icon(Icons.email_outlined, color: Colors.grey),
                ),
                SizedBox(height: 26),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff24252C),
                    ),
                  ),
                ),
                TextFormFieldHelper(
                  hint: 'Enter your Password',
                  controller: password,
                  isPassword: true,
                  validator: Validator.validatePassword,
                  borderRadius: BorderRadius.circular(10),
                ),
                SizedBox(height: 50),
                CustomElevatedButton(
                  width: double.infinity,
                  height: 48,
                  text: 'Login',
                  onPressed: () async {
                    if (loginFormKey.currentState!.validate()) {
                      AppDialog.showLoadingDialog(context);
                      await login(email.text.trim(), password.text.trim())
                          .then((_) {
                            Navigator.of(context).pop();
                            Navigator.pushReplacementNamed(
                              context,
                              HomeScreen.routeName,
                            );
                            email.clear();
                            password.clear();
                          })
                          .catchError((error) {
                            Navigator.of(context).pop();
                            AppDialog.showErrorDialog(
                              context,
                              error.toString(),
                            );
                          });
                      //navigate();
                      //AppDialog.showErrorDialog(context, 'Show Error Details Here Show Error Details Here Show Error Details Here Show Error Details Here Show Error Details Here');
                    }
                  },
                ),
                SizedBox(height: 75),
                Align(
                  alignment: AlignmentGeometry.center,
                  child: Text(
                    '- Or sign in with -',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: ColorsConstants.greyColor,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 36,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          width: 1.5,
                          color: ColorsConstants.greyColor,
                        ),
                      ),
                      child: Image.asset(
                        'assets/icons/googleColored.png',
                        width: 48,
                        height: 48,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          width: 1.5,
                          color: ColorsConstants.greyColor,
                        ),
                      ),
                      child: Image.asset(
                        'assets/icons/facebookColored.png',
                        width: 48,
                        height: 48,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: MediaQuery.of(context).viewInsets.bottom == 0
          ? CustomRichText(
              firstText: 'Don’t have an account? ',
              secondText: 'Register',
              onTap: () {
                Navigator.pushNamed(context, 'RegisterScreen');
              },
            )
          : SizedBox.shrink(),
    );
  }
}
