import 'package:evently_app/core/resources/colors_manager.dart';
import 'package:evently_app/core/widgets/event_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 80.h,
        title: TextFormField(
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 16.h,),
            hintText: "Search for Event",
            filled: true,
            fillColor: Colors.transparent,
            hintStyle: GoogleFonts.inter(fontWeight: FontWeight.w700,color: ColorsManager.blue,fontSize: 14.sp),
            prefixIcon: Icon(Icons.search,color: ColorsManager.blue,),
            enabledBorder:  OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: ColorsManager.blue,width: 1),
            ),
              focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: ColorsManager.blue,width: 1),
          ),
        ),
      ),
    ),
      body: Expanded(
        child: ListView.separated(
          padding: REdgeInsets.symmetric(vertical: 16),
          separatorBuilder: (context, index) => SizedBox(height: 16.h),
          itemBuilder: (context, index) => EventItem(),
          itemCount: 5,
        ),
      ),
    );
  }
}
