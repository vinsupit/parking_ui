import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:parking/style/font%20style/fontstyle.dart';



class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback onpressed;
  const CustomButton({super.key, required this.title, required this.onpressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 40.h,
        width: 250.w,
        child: ElevatedButton.icon(
          onPressed: onpressed,
          label: Text(title,style: ParkingStyle.headingSmall(color: Colors.white, fntweight: FontWeight.bold)),
          style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              backgroundColor: Colors.green,
              foregroundColor: Colors.white),
        ));
  }
}
