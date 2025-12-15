import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tasky_app/core/utils/app_dialog.dart';
import 'package:tasky_app/core/widgets/custom_elevated_button.dart';
import 'package:tasky_app/core/widgets/text_form_field_helper.dart';
import 'package:tasky_app/core/widgets/validator.dart';
import 'package:tasky_app/features/auth/data/firebase/auth_firebase.dart';
import 'package:tasky_app/features/auth/ui/view/login_screen.dart';
import 'package:tasky_app/features/auth/ui/widgets/custom_rich_text.dart';
import '../../../../core/constants/colors_constants.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  static const routeName = 'RegisterScreen';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  final TextEditingController userName = TextEditingController();
  final GlobalKey<FormState> registerFormKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    email.dispose();
    password.dispose();
    confirmPassword.dispose();
  }

  Future<void> register(String email, String password) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        log('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        log('The account already exists for that email.');
      }
    } catch (e) {
      log(e.toString());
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
            key: registerFormKey,
            child: Column(
              spacing: 7,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: AlignmentGeometry.center,
                  child: Image.asset('assets/images/taskyLoginLogoImage.png'),
                ),
                SizedBox(height: 35),
                RichText(
                  text: TextSpan(
                    text: 'Sign',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: ColorsConstants.primaryPurpleColor,
                    ),
                    children: [
                      TextSpan(
                        text: 'up to your account',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          color: ColorsConstants.primaryBlackColor,
                        ),
                      ),
                    ],
                  ),
                ),
                //SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text(
                    'Username',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff24252C),
                    ),
                  ),
                ),
                TextFormFieldHelper(
                  controller: userName,
                  keyboardType: TextInputType.name,
                  validator: Validator.validateName,
                  hint: 'Enter your username',
                  borderRadius: BorderRadius.circular(10),
                  suffixWidget: Icon(Icons.person
                    ,color: Colors.grey,),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text(
                    'Email',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff24252C),
                    ),
                  ),
                ),
                TextFormFieldHelper(
                  hint: 'Enter your email',
                  keyboardType: TextInputType.emailAddress,
                  borderRadius: BorderRadius.circular(10),
                  validator: Validator.validateEmail,
                  controller: email,
                  suffixWidget: Icon(Icons.email_rounded,color: Colors.grey,),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff24252C),
                    ),
                  ),
                ),
                TextFormFieldHelper(
                  hint: 'Password...',
                  controller: password,
                  isPassword: true,
                  validator: Validator.validatePassword,
                  borderRadius: BorderRadius.circular(10),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text(
                    'Confirm Password',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff24252C),
                    ),
                  ),
                ),
                TextFormFieldHelper(
                  hint: 'Password...',
                  isPassword: true,
                  controller: confirmPassword,
                  borderRadius: BorderRadius.circular(10),
                  validator: (val) {
                    return Validator.validateConfirmPassword(
                      confirmPassword.text,
                      password.text,
                    );
                  },
                ),
                SizedBox(height: 10),
                CustomElevatedButton(
                  width: double.infinity,
                  height: 48,
                  text: 'Register',
                  onPressed: () async {
                    if (registerFormKey.currentState!.validate()) {
                      AppDialog.showLoadingDialog(context);
                      await register(email.text, password.text)
                          .then((_) async {
                            await AuthFirebase.addUser(
                              email: email.text,
                              password: password.text,
                              userName: userName.text,
                            );
                            Navigator.of(context).pop();
                            Navigator.of(
                              context,
                            ).pushNamed(LoginScreen.routeName);
                          })
                          .catchError((error) {
                            Navigator.of(context).pop();
                            AppDialog.showErrorDialog(
                              context,
                              error.toString(),
                            );
                          });
                      //   navigate();
                    }
                  },
                ),
                SizedBox(height: 5),
                Align(
                  alignment: AlignmentGeometry.center,
                  child: Text(
                    '- Or sign up with -',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: ColorsConstants.greyColor,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 36,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8,vertical: 12),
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
                      padding: EdgeInsets.symmetric(horizontal: 8,vertical: 12),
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
              firstText: 'Already have an account? ',
              secondText: 'Login',
              onTap: () {
                Navigator.pop(context);
              },
            )
          : SizedBox.shrink(),
    );
  }

  void navigate() {
    if (!mounted) return;
    Navigator.pop(context);
  }
}
