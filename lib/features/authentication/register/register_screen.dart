import 'package:evently_app/core/resources/assets_manager.dart';
import 'package:evently_app/core/resources/colors_manager.dart';
import 'package:evently_app/core/routes_manager.dart';
import 'package:evently_app/core/utils.dart';
import 'package:evently_app/core/widgets/custom_elevated_button.dart';
import 'package:evently_app/core/widgets/custom_text_button.dart';
import 'package:evently_app/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool securePassword = true;
  bool securePasswordConfirm = true;
  var formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController rePasswordController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    rePasswordController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    rePasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset(
                  ImageAssets.eventlyLogo,
                  width: 136.w,
                  height: 186.h,
                ),
                SizedBox(height: 24.h),
                CustomTextFormField(
                  controller: nameController,
                  hintText: "Name",
                  prefixIcon: Icons.person,
                  keyboardType: TextInputType.name,
                  validator: (input) {
                    if (input == null || input.trim().isEmpty) {
                      return "Name Is Required";
                    }
                    if (input.length < 5) {
                      return "Name Should Have At Least 5 Characters";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: emailController,
                  hintText: "E-mail",
                  prefixIcon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (input) {
                    if (input == null || input.trim().isEmpty) {
                      return "E-mail s required";
                    }
                    if (!ValidationUtils.isValidEmail(input)) {
                      return "Invalid E-mail";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: passwordController,
                  validator: (input) {
                    if (input == null || input.trim().isEmpty) {
                      return "Password Is Required";
                    }
                    if (input.length < 6) {
                      return "Password Should Have At Least 6 Characters";
                    }
                    return null;
                  },
                  hintText: "Password",
                  prefixIcon: Icons.lock,
                  secureText: securePassword,
                  suffixIcon: IconButton(
                    onPressed: () {
                      securePassword = !securePassword;
                      setState(() {});
                    },
                    icon: Icon(
                      securePassword ? Icons.visibility_off : Icons.visibility,
                    ),
                  ),
                  keyboardType: TextInputType.visiblePassword,
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: rePasswordController,
                  validator: (input) {
                    if (input == null || input.trim().isEmpty) {
                      return "Please Confirm Your Password";
                    }
                    if (input != passwordController.text) {
                      return "Password Doesn't Match";
                    }
                    return null;
                  },
                  hintText: "RE-Password",
                  secureText: securePasswordConfirm,
                  prefixIcon: Icons.lock,
                  suffixIcon: IconButton(
                    onPressed: () {
                      securePasswordConfirm = !securePasswordConfirm;
                      setState(() {});
                    },
                    icon: Icon(
                      securePasswordConfirm
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                  keyboardType: TextInputType.visiblePassword,
                ),
                SizedBox(height: 16.h),
                Container(
                  width: double.infinity,
                  child: CustomElevatedButton(
                    onPress: _createAccount,
                    text: "Create Account",
                  ),
                ),
                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already Have Account? ",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    CustomTextButton(
                      onPress: () {
                        Navigator.pushReplacementNamed(
                          context,
                          RoutesManager.login,
                        );
                      },
                      text: "Login",
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _createAccount() {
    if (formKey.currentState?.validate() == false) return;
  }
}
