import 'package:flutter/material.dart';
import 'package:parking/screens/vehicles/total%20vehicle/widget/totalvehicleui.dart';

import '../../../../style/color/color.dart';
import '../../../../style/font style/fontstyle.dart';

class TotalVehicleCount extends StatelessWidget {
  const TotalVehicleCount({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Total Vehicles'),
        centerTitle: true,
        titleTextStyle: ParkingStyle.headingMedium(color: Colors.white, fntweight: FontWeight.bold),
        leading: IconButton(
            onPressed: () { Navigator.pushNamed(context, '/dashboardscreen');},
            icon: Icon(
              Icons.arrow_back             ,
              color: Colors.white,
              size: 30,
            )),
        backgroundColor: ParkingColors.violet,
      ),
      body: Column(
        children: [
          SizedBox(height: 20,),
          InkWell(child: TotalVehicleUI1(title:"Total Bike's in the Parking", count: "10", imagepath: 'assets/images/bike.png')),
          SizedBox(height: 20,),
          InkWell(child: TotalVehicleUI2(title:"Total Auto's in the Parking", count: "10", imagepath: 'assets/images/auto.png')),
          SizedBox(height: 20,),
          InkWell(child: TotalVehicleUI1(title:"Total Car's in the Parking", count: "10", imagepath: 'assets/images/car.png')),
          SizedBox(height: 20,),
          InkWell(child: TotalVehicleUI2(title:"Total Van's in the Parking", count: "10", imagepath: 'assets/images/van.png')),
          SizedBox(height: 20,),
          InkWell(child: TotalVehicleUI1(title:"Total Bus'es in the Parking", count: "10", imagepath: 'assets/images/bus.png')),
        ],
      ),
    );
  }
}
