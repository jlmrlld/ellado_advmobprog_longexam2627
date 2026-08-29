import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_textformfield.dart';
import '../widgets/custom_inkwell_button.dart';
import '../services/user_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  //identify and validate the login form
  final _formKey = GlobalKey<FormState>();

  //controllers used to get username and password
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  //show a loading indicator while waiting for API
  bool _isLoading = false;

  //controls if the password is hidden or visible
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  //it sends the entered username and password to the API
  void _login() async {
    //responsible for communicating with the backend API
    UserService userService = UserService();
    //changes the login state to true
    setState(() {
      _isLoading = true;
    });

    //validates username and password fields
    if (_formKey.currentState!.validate()) {
      try {
        //checks if the credentials are valid
        final response = await userService.loginUser(
          _usernameController.text,
          _passwordController.text,
        );

        //saves the user's information
        await userService.saveUserData(response);

        if (!mounted) return;
        setState(() {
          _isLoading = false;
        });

        Navigator.pushReplacementNamed(context, '/home', arguments: response);
      } catch (e) {
        if (!mounted) return;
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login failed: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    //to change the theme based of the user preference
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: SizedBox(
          height: ScreenUtil().screenHeight,
          width: ScreenUtil().screenWidth,
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: ScreenUtil().screenWidth,
                  height: ScreenUtil().setHeight(40),
                  color: theme.colorScheme.primary,
                ),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(25),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/ownLogoKonnect.png',
                        height: ScreenUtil().setHeight(200),
                      ),

                      SizedBox(height: ScreenUtil().setHeight(30)),

                      CustomTextFormField(
                        height: ScreenUtil().setHeight(10),
                        width: ScreenUtil().setWidth(10),
                        controller: _usernameController,
                        validator: (value) => value == null || value.isEmpty
                            ? 'Please enter username'
                            : null,
                        onSaved: (value) => _usernameController.text = value!,
                        fontSize: ScreenUtil().setSp(15),
                        fontColor: theme.colorScheme.primary,
                        hintTextSize: ScreenUtil().setSp(15),
                        hintText: 'Username',
                      ),

                      SizedBox(height: ScreenUtil().setHeight(20)),

                      CustomTextFormField(
                        height: ScreenUtil().setHeight(10),
                        width: ScreenUtil().setWidth(10),
                        controller: _passwordController,
                        isObscure: _obscurePassword,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        validator: (value) => value == null || value.isEmpty
                            ? 'Enter your password'
                            : null,
                        onSaved: (value) => _passwordController.text = value!,
                        fontSize: ScreenUtil().setSp(15),
                        fontColor: theme.colorScheme.primary,
                        hintTextSize: ScreenUtil().setSp(15),
                        hintText: 'Password',
                      ),

                      SizedBox(height: ScreenUtil().setHeight(50)),

                      CustomInkwellButton(
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            _formKey.currentState!.save();
                            _login();
                          }
                        },
                        height: ScreenUtil().setHeight(40),
                        width: ScreenUtil().screenWidth,
                        buttonName: 'Login',
                        fontSize: ScreenUtil().setSp(15),
                      ),
                    ],
                  ),
                ),

                Container(
                  width: ScreenUtil().screenWidth,
                  height: ScreenUtil().setHeight(40),
                  color: theme.colorScheme.primary,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'You do not have an account? ',
                        style: TextStyle(
                          color:  theme.colorScheme.onPrimary.withOpacity(0.8),
                          fontSize: ScreenUtil().setSp(15),
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            Navigator.popAndPushNamed(context, '/register'),
                        child: Text(
                          'Register',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontSize: ScreenUtil().setSp(15),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
