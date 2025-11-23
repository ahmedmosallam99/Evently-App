import 'package:evently_app/core/resources/assets_manager.dart';
import 'package:evently_app/core/resources/colors_manager.dart';
import 'package:evently_app/core/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          height: 230.h,
          decoration: BoxDecoration(
            color: ColorsManager.blue,
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(80.r)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 62, left: 28),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 124,
                  height: 124,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(ImageAssets.profile),
                      fit: BoxFit.cover,
                    ),
                    color: ColorsManager.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(60),
                      bottomRight: Radius.circular(60),
                      topRight: Radius.circular(60),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Ahmed Mosallam",
                      style: GoogleFonts.inter(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: ColorsManager.white,
                      ),
                    ),
                    Text(
                      "blues@gmail.com",
                      style: GoogleFonts.inter(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: ColorsManager.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              Text("Language", style: Theme.of(context).textTheme.labelLarge),
              SizedBox(height: 16.h),
              Container(
                padding: EdgeInsets.all(8),
                width: double.infinity,

                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: ColorsManager.purple, width: 1),
                ),
                child: Row(
                  children: [
                    Text(
                      "English",
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: ColorsManager.purple,
                      ),
                    ),
                    Spacer(),
                    DropdownButton<String>(
                      dropdownColor: ColorsManager.purple,
                      iconEnabledColor: ColorsManager.purple,
                      style: TextStyle(color: ColorsManager.white,fontSize: 20,),
                      items: <String>["English", "Arabic"].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (_) {},
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              Text("Theme", style: Theme.of(context).textTheme.labelLarge),
              SizedBox(height: 16.h),
              Container(
                padding: EdgeInsets.all(8),
                width: double.infinity,

                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: ColorsManager.purple, width: 1),
                ),
                child: Row(
                  children: [
                    Text(
                      "Light",
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: ColorsManager.purple,
                      ),
                    ),
                    Spacer(),
                    DropdownButton<String>(
                      dropdownColor: ColorsManager.purple,
                      iconEnabledColor: ColorsManager.purple,
                      style: TextStyle(color: ColorsManager.white,fontSize: 20,),
                      items: <String>["Light", "Dark"].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (_) {},
                    ),
                  ],
                ),
              ),
              SizedBox(height: 215.h),
              ElevatedButton(onPressed: (){},
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorsManager.red,
                minimumSize: Size(double.infinity, 50.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r)
                )
              ),    
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.logout,color: ColorsManager.white,),
                      SizedBox(width: 8.w,),
                      Text("Logout",style: GoogleFonts.inter(fontWeight: FontWeight.w400,fontSize: 20.sp,color: ColorsManager.white),)
                    ],
                  ))
            ],
          ),
        ),
      ],
    );
  }
}
