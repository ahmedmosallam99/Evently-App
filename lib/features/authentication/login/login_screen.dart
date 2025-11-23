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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var formKey =GlobalKey<FormState>();
  bool secure = true;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController=TextEditingController();
    passwordController=TextEditingController();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 16.h),
                Image.asset(ImageAssets.eventlyLogo, width: 136.w, height: 186.h),
                SizedBox(height: 24.h),
                CustomTextFormField(
                  controller: emailController,
                  validator: (input){
                    if(input == null || input.trim().isEmpty){
                      return"E-mail Is Required";
                    }
                    if(!ValidationUtils.isValidEmail(input)){
                      return "Invalid E-mail";
                    }
                    return null;
                  },
                  hintText: "E-mail",
                  prefixIcon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: passwordController,
                  validator: (input){
                    if(input == null || input.trim().isEmpty){
                      return"Password Is Required";
                    }
                    if(input.length < 6){
                      return "Invalid Password";
                    }
                    return null;
                  },
                  secureText: secure,
                  hintText: "Password",
                  prefixIcon: Icons.lock,
                  suffixIcon: IconButton(onPressed: (){
                    secure =! secure;
                    setState(() {

                    });
                  }, icon: Icon(secure ? Icons.visibility_off :Icons.visibility)),
                  keyboardType: TextInputType.visiblePassword,
                ),
                SizedBox(height: 16.h),
                CustomTextButton(
                  onPress: () {},
                  textAlign: TextAlign.right,
                  text: "Forget Password",
                ),
                SizedBox(height: 24.h),
                CustomElevatedButton(onPress: _login, text: "Login"),
                SizedBox(height: 24.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't Have Account? ",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    CustomTextButton(
                      onPress: () {
                        Navigator.pushReplacementNamed(
                          context,
                          RoutesManager.register,
                        );
                      },
                      text: "Create Account",
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
                SizedBox(height: 24.h),
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        thickness: 1,
                        color: ColorsManager.blue,
                        indent: 42,
                        endIndent: 16,
                      ),
                    ),
                    Text("Or",style: Theme.of(context).textTheme.titleSmall,),
                    Expanded(
                      child: Divider(
                        thickness: 1,
                        color: ColorsManager.blue,
                        indent: 42,
                        endIndent: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(0,55),
                    side: BorderSide(color: ColorsManager.purple, width: 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(ImageAssets.googleLogo),
                      SizedBox(width: 10.w),
                      Text(
                        "Login With Google",
                        style: GoogleFonts.inter(
                          fontSize: 20.sp,
                          color: ColorsManager.purple,
                          fontWeight: FontWeight.w500,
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
  void _login(){
    if(formKey.currentState!.validate() == false)return;
    Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);

  }
}

