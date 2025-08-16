import 'package:flutter/material.dart';
import '../../../../style/font style/fontstyle.dart';

class TotalVehicleUI1 extends StatelessWidget {
  final String title;
  final String count;
  final String imagepath;
  const TotalVehicleUI1({super.key, required this.title, required this.count, required this.imagepath});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        height:120,
        decoration:BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 4,
                  spreadRadius: 4
              )
            ]
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [
            Image(image: AssetImage('${imagepath}'),height: 80,),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("${title}",style: ParkingStyle.headingLarge(color: Colors.black, fntweight: FontWeight.bold),),
                SizedBox(height: 5,),
                Text("${count}",style: ParkingStyle.splashheading(color: Colors.red, fntweight: FontWeight.bold),)
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TotalVehicleUI2 extends StatelessWidget {
  final String title;
  final String count;
  final String imagepath;
  const TotalVehicleUI2({super.key, required this.title, required this.count, required this.imagepath});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        height:120,
        decoration:BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 4,
                  spreadRadius: 4
              )
            ]
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("${title}",style: ParkingStyle.headingLarge(color: Colors.black, fntweight: FontWeight.bold),),
                SizedBox(height: 5,),
                Text("${count}",style: ParkingStyle.splashheading(color: Colors.red, fntweight: FontWeight.bold),)
              ],
            ),
            Image(image: AssetImage('${imagepath}'),height: 80,),
          ],
        ),
      ),
    );
  }
}