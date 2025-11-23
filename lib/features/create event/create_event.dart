import 'package:evently_app/core/resources/assets_manager.dart';
import 'package:evently_app/core/resources/colors_manager.dart';
import 'package:evently_app/core/widgets/custom_tab_bar.dart';
import 'package:evently_app/core/widgets/custom_text_button.dart';
import 'package:evently_app/core/widgets/custom_text_form_field.dart';
import 'package:evently_app/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CreateEvent extends StatefulWidget {
  const CreateEvent({super.key});

  @override
  State<CreateEvent> createState() => _CreateEventState();
}

class _CreateEventState extends State<CreateEvent> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
          toolbarHeight: 30.h,
          elevation: 0, title: Text("Create Event")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(ImageAssets.gaming, height: 222),
              ),
              SizedBox(height: 12.h),
              CustomTabBar(
                categories: CategoryModel.categories,
                unselectedFgColor: ColorsManager.blue,
                selectedFgColor: ColorsManager.white,
                selectedBgColor: ColorsManager.blue,
                unselectedBgColor: Colors.transparent,
              ),
              SizedBox(height: 8.h),
              Text("Title", style: Theme
                  .of(context)
                  .textTheme
                  .titleMedium),
              SizedBox(height: 8.h),
              CustomTextFormField(
                hintText: "Event Title",
                prefixIcon: Icons.edit_note,
                validator: (input) {
                  if (input == null || input
                      .trim()
                      .isEmpty) {
                    return "title is required";
                  }
                  return null;
                },
              ),
              SizedBox(height: 12.h),
              Text("Description", style: Theme
                  .of(context)
                  .textTheme
                  .titleMedium),
              SizedBox(height: 8.h),
              CustomTextFormField(
                hintText: "Event Description",
                prefixIcon: null,
                lines: 4,
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Icon(Icons.date_range_rounded, color: Theme.of(context).primaryColorDark),
                  SizedBox(width: 8.w),
                  Text(
                    "Event Date",
                    style: Theme
                        .of(context)
                        .textTheme
                        .titleMedium,
                  ),
                  Spacer(),
                  CustomTextButton(
                    onPress: () {
                      showDatePicker(
                        context: context,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(Duration(days: 365)),
                      );
                    },
                    text: "Choose Date",
                    underline: false,
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Icon(Icons.access_time,color:  Theme.of(context).primaryColorDark),
                  SizedBox(width: 8),
                  Text(
                    "Event Time",
                    style: Theme
                        .of(context)
                        .textTheme
                        .titleMedium,
                  ),
                  Spacer(),
                  CustomTextButton(
                    onPress: () {
                      showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                    },
                    text: "Choose Time",
                    underline: false,
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Text("Location", style: Theme
                  .of(context)
                  .textTheme
                  .titleMedium),
              SizedBox(height: 8.h),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorsManager.white,
                  minimumSize: Size(double.infinity, 55.h),
                  side: BorderSide(color: ColorsManager.blue),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Card(
                      color: ColorsManager.blue,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(
                          Icons.my_location,
                          color: ColorsManager.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      "Choose Event Location",
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: ColorsManager.blue,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.keyboard_arrow_right, color: ColorsManager.blue,)
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              ElevatedButton(
                onPressed: _addEvent,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorsManager.blue,
                  minimumSize: Size(double.infinity, 45.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text("Add Event", style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    fontSize: 20.sp,
                    color: ColorsManager.white),),

              ),
            ],
          ),
        ),
      ),
    );
  }


  void _addEvent() {
    if(_formKey.currentState?.validate() == false)return;

  }
}