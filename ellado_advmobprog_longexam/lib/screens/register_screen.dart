import 'package:ellado_mogprog/constants.dart';
import 'package:ellado_mogprog/widgets/custom_font.dart';
import 'package:ellado_mogprog/widgets/custom_inkwell_button.dart';
import 'package:ellado_mogprog/widgets/custom_textformfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_dialogs.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController firstnameController = TextEditingController();
  TextEditingController lastnameController = TextEditingController();
  TextEditingController mobilenumController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();

  bool _isObscurePass = true;
  bool _isObscureConfirm = true;

  void register() {
    String firstName = firstnameController.text;
    String lastName = lastnameController.text;
    String mobile = mobilenumController.text;
    String password = passwordController.text;
    String confirmPass = confirmpasswordController.text;

    if (firstName.isEmpty ||
        lastName.isEmpty ||
        mobile.isEmpty ||
        password.isEmpty ||
        confirmPass.isEmpty) {
      customDialog(
        context,
        title: "Missing Informations",
        content: "All fields are required to continue.",
      );
      return;
    }

    if (mobile.length != 11 || !mobile.startsWith("09")) {
      customDialog(
        context,
        title: "Invalid Mobile Number",
        content: "The mobile number must be 11 digits and start with '09'.",
      );
      return;
    }

    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[^a-zA-Z0-9]).{8,}$';

    RegExp regExp = RegExp(pattern);

    if (!regExp.hasMatch(password)) {
      customDialog(
        context,
        title: "Weak Password",
        content:
            "Password should be at least 8 characters and include uppercase, lowercase, numbers, and a special character.",
      );
      return;
    }

    if (password != confirmPass) {
      customDialog(
        context,
        title: "Mismatch Password",
        content: "Passwords do not match.",
      );
      return;
    }

    customDialog(
      context,
      title: "Registration Success",
      content: "Welcome, $firstName! Your account has been created.",
    );
  }

  @override
  void dispose() {
    firstnameController.dispose();
    lastnameController.dispose();
    mobilenumController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    confirmpasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Theme colors
    final primaryColor = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final secondaryTextColor =
        isDark ? Colors.grey.shade400 : Colors.black45;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      body: SingleChildScrollView(
        child: Container(
          height: ScreenUtil().screenHeight,
          width: ScreenUtil().screenWidth,
          padding: EdgeInsets.fromLTRB(
            ScreenUtil().setWidth(25),
            ScreenUtil().setHeight(40),
            ScreenUtil().setWidth(25),
            ScreenUtil().setHeight(10),
          ),

          child: Column(
            children: [
              SizedBox(height: ScreenUtil().setHeight(25)),

              // REGISTER TITLE
              CustomFont(
                text: 'Register Here',
                fontSize: ScreenUtil().setSp(50),
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),

              SizedBox(height: ScreenUtil().setHeight(25)),

              // FIRST NAME
              CustomTextFormField(
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: textColor,
                hintText: 'First Name',
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: firstnameController,
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              // LAST NAME
              CustomTextFormField(
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: textColor,
                hintText: 'Last Name',
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: lastnameController,
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              // MOBILE NUMBER
              CustomTextFormField(
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: textColor,
                hintText: 'Mobile Num',
                keyboardType: TextInputType.number,
                maxLength: 11,
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: mobilenumController,
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              // PASSWORD
              CustomTextFormField(
                isObscure: _isObscurePass,
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: textColor,
                hintText: 'Password',
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: passwordController,

                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _isObscurePass = !_isObscurePass;
                    });
                  },
                  icon: Icon(
                    _isObscurePass
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: primaryColor,
                  ),
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              // PASSWORD REQUIREMENTS
              Text(
                '(Password should be 8 characters, a mixture of letters and numbers consisting of at least one special character with Uppercase and Lowercase letters.)',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: secondaryTextColor,
                  fontSize: ScreenUtil().setSp(10),
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              // CONFIRM PASSWORD
              CustomTextFormField(
                isObscure: _isObscureConfirm,
                hintText: 'Confirm Password',
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: textColor,
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: confirmpasswordController,

                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _isObscureConfirm = !_isObscureConfirm;
                    });
                  },
                  icon: Icon(
                    _isObscureConfirm
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: primaryColor,
                  ),
                ),
              ),

              const Spacer(),

              // LOGIN LINK
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'You have an account? ',
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: ScreenUtil().setSp(15),
                    ),
                  ),

                  GestureDetector(
                    onTap: () =>
                        Navigator.popAndPushNamed(context, '/login'),

                    child: Text(
                      'Login here',
                      style: TextStyle(
                        color: primaryColor,
                        fontSize: ScreenUtil().setSp(15),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              // SUBMIT BUTTON
              CustomInkwellButton(
                onTap: () => register(),
                height: ScreenUtil().setHeight(45),
                width: ScreenUtil().screenWidth,
                fontSize: ScreenUtil().setSp(15),
                fontWeight: FontWeight.bold,
                buttonName: 'Submit',
                bgColor: primaryColor,
                fontColor: theme.colorScheme.onPrimary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}