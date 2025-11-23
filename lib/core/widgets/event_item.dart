
import 'package:evently_app/core/resources/assets_manager.dart';
import 'package:evently_app/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class EventItem extends StatelessWidget {
  const EventItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      margin:    EdgeInsets.symmetric(horizontal: 14.h),
      width: double.infinity,
      height: 203.h,
      decoration: BoxDecoration(
        border: Border.all(color: ColorsManager.blue,width: 1),
        borderRadius: BorderRadius.circular(16.r),
        image: DecorationImage(
          fit: BoxFit.cover,
            image: AssetImage(ImageAssets.birthday))
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Theme.of(context).cardTheme.color,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text("21",style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 20)),
                  Text("Nov",style: Theme.of(context).textTheme.labelSmall)

                ],
              ),
            ),
          ),
          Spacer(),
          Card(
            child: Row(
              children: [
                Expanded(child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("this is gaming event",style: Theme.of(context).textTheme.labelMedium),
                )),
                IconButton(onPressed: (){}, icon: Icon(Icons.favorite_outline,color: ColorsManager.blue,))

              ],
            ),
          )

        ],
      ),
    );
  }
}
