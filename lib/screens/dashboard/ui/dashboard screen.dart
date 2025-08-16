import 'package:flutter/material.dart';
import 'package:parking/screens/dashboard/widgets/dashboardui.dart';
import 'package:parking/style/color/color.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        actions: [
          IconButton(
              onPressed: () {
                Navigator.pushNamed(context, '/loginscreen');
              },
              icon: Icon(
                Icons.logout,
                color: Colors.white,
                size: 30,
              )),
        ],
        leading: IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.sort,
              color: Colors.white,
              size: 30,
            )),
        backgroundColor: ParkingColors.violet,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                ),
                GestureDetector(
                  onTap: (){Navigator.pushNamed(context, '/vehiclescount');},
                    child: DashboardUI1(
                        title: "Total Vehicle's in Parking",
                        count: "50",
                        imagepath: 'assets/images/totalparking.png')),
                SizedBox(
                  height: 20,
                ),
                GestureDetector(
                    child: DashboardUI2(
                        title: "Checkout Vehicle's",
                        count: "25",
                        imagepath: 'assets/images/totalparking.png')),
                SizedBox(
                  height: 20,
                ),
                GestureDetector(
                    child: DashboardUI1(
                        title: "Parking Vehicle's",
                        count: "25",
                        imagepath: 'assets/images/totalparking.png')),
              ],
            ),
          )
        ],
      ),
    );
  }
}
