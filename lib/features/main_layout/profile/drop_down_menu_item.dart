import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/resources/colors_manager.dart';

class DropDownMenuItem extends StatelessWidget {
  const DropDownMenuItem({super.key,required this.label,required this.menuItem,required this.selectedItem,required this.onChange});
  final String label;
  final List<String>menuItem;
  final selectedItem;
  final void Function(String?) onChange;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge),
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
              SizedBox(width: 3.w,),
              Text(
                selectedItem,
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: ColorsManager.purple,
                ),
              ),
              Spacer(),
              DropdownButton<String>(
                underline: SizedBox.shrink(),
                dropdownColor: ColorsManager.purple,
                iconEnabledColor: ColorsManager.purple,
                style: TextStyle(color: ColorsManager.white,fontSize: 20,),
                items: menuItem.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: onChange,
              ),
            ],
          ),
        ),
      ],

    );
  }
}
