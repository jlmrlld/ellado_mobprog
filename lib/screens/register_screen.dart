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

  //Enhancement 2
  void register() {
    String firstName = firstnameController.text;
    String lastName = lastnameController.text;
    String mobile = mobilenumController.text;
    String password = passwordController.text;
    String confirmPass = confirmpasswordController.text;

    //Check for Empty Fields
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

    // Check Mobile Number (Must be 11 digits)
    if (mobile.length != 11 || !mobile.startsWith("09")) {
      customDialog(
        context,
        title: "Invalid Mobile Number",
        content: "The mobile number must be 11 digits and start with '09'.",
      );
      return;
    }

    // Check Password
    // Updated pattern: Allows ANY special character (non-alphanumeric)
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

    // Check Password Match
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
  Widget build(BuildContext context) {
    return Scaffold(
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
              CustomFont(
                text: 'Register Here',
                fontSize: ScreenUtil().setSp(50),
                fontWeight: FontWeight.bold,
                color: FB_DARK_PRIMARY,
              ),
              SizedBox(height: ScreenUtil().setHeight(25)),

              // First Name
              CustomTextFormField(
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: FB_DARK_PRIMARY, // Fixed null color
                hintText: 'First Name',
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: firstnameController,
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),

              // Last Name
              CustomTextFormField(
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: FB_DARK_PRIMARY,
                hintText: 'Last Name',
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: lastnameController,
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),

              // Mobile Number
              CustomTextFormField(
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: FB_DARK_PRIMARY,
                hintText: 'Mobile Num',
                keyboardType: TextInputType.number,
                maxLength: 11,
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: mobilenumController,
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),

              // Password Field
              CustomTextFormField(
                isObscure: _isObscurePass,
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: FB_DARK_PRIMARY,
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
                    _isObscurePass ? Icons.visibility_off : Icons.visibility,
                    color: FB_DARK_PRIMARY,
                  ),
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              Text(
                '(Password should be 8 characters, a mixture of letter and numbers consisting of at least one special character with Uppercase and Lowercase letters.)',
                style: TextStyle(
                  color: Colors.black45,
                  fontSize: ScreenUtil().setSp(10),
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              // Confirm Password Field
              CustomTextFormField(
                isObscure: _isObscureConfirm,
                hintText: 'Confirm Password',
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: FB_DARK_PRIMARY,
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
                    _isObscureConfirm ? Icons.visibility_off : Icons.visibility,
                    color: FB_DARK_PRIMARY,
                  ),
                ),
              ),
              const Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'You have an account? ',
                    style: TextStyle(
                      color: Colors.black45,
                      fontSize: ScreenUtil().setSp(15),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.popAndPushNamed(context, '/login'),
                    child: Text(
                      'Login here',
                      style: TextStyle(
                        color: FB_DARK_PRIMARY,
                        fontSize: ScreenUtil().setSp(15),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomInkwellButton(
                onTap: () => register(),
                height: ScreenUtil().setHeight(45),
                width: ScreenUtil().screenWidth,
                fontSize: ScreenUtil().setSp(15),
                fontWeight: FontWeight.bold,
                buttonName: 'Submit',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
